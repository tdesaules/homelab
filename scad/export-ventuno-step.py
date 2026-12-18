"""Generate the OpenSCAD display mesh from the Arduino VENTUNO Q STEP.

    uv run --no-project --with cadquery==2.8.0 python scad/export-ventuno-step.py

Arduino VENTUNO Q ABX00181, CC BY-SA 4.0:
https://creativecommons.org/licenses/by-sa/4.0/

Preserve STEP coordinates and all components, without boolean fusion.
PCB: X=0..100, Y=0..160, top Z=0, underside Z=-1.9971004 mm.
This source is the bare board, without the heatsink/fan assembly.
"""
from hashlib import sha256
from pathlib import Path
from xml.sax.saxutils import escape
from zipfile import ZipFile, ZIP_DEFLATED

import cadquery as cq
import numpy as np

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "sbc/arduino-ventuno-q/ABX00181-step/VENTUNOQ.step"
TARGET = HERE / "arduino-ventuno-q-step.3mf"


def main():
    shape = cq.importers.importStep(str(SOURCE)).val()
    b = shape.BoundingBox()
    bounds = [b.xmin, b.ymin, b.zmin, b.xmax, b.ymax, b.zmax]
    expected = [0, -.350982361, -6.5971, 102.348052732, 160, 16.400001495]
    assert all(abs(a-b) < .00001 for a, b in zip(bounds, expected)), bounds
    pcb = max(shape.Solids(), key=lambda s: s.Volume()).BoundingBox()
    assert abs(pcb.xlen-100) < .00001 and abs(pcb.ylen-160) < .00001
    assert abs(pcb.zmin+1.9971004) < .00001 and abs(pcb.zmax) < .00001
    vertices, triangles = shape.tessellate(.2, .4)
    # Weld coincident face-edge vertices to keep the display mesh compact.
    vertices, remap = np.unique(np.round([v.toTuple() for v in vertices], 9),
                                axis=0, return_inverse=True)
    triangles = remap[np.asarray(triangles)]
    triangles = triangles[(triangles[:, 0] != triangles[:, 1])
                          & (triangles[:, 1] != triangles[:, 2])
                          & (triangles[:, 0] != triangles[:, 2])]
    pending = TARGET.with_suffix(".3mf.tmp")
    try:
        with ZipFile(pending, "w", compression=ZIP_DEFLATED) as archive:
            archive.writestr("[Content_Types].xml",
                '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
                '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
                '<Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>'
                '</Types>')
            archive.writestr("_rels/.rels",
                '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
                '<Relationship Target="/3D/3dmodel.model" Id="rel0" '
                'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>'
                '</Relationships>')
            with archive.open("3D/3dmodel.model", "w") as stream:
                def write(text):
                    stream.write(text.encode("utf-8"))
                write('<model unit="millimeter" xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02">')
                for name, value in {
                    "Title": "Arduino VENTUNO Q ABX00181 - bare board",
                    "Designer": "Arduino",
                    "LicenseTerms": "CC BY-SA 4.0 https://creativecommons.org/licenses/by-sa/4.0/",
                    "Description": f"Source: {SOURCE.relative_to(HERE.parent)}; SHA256={sha256(SOURCE.read_bytes()).hexdigest()}",
                    "Application": f"CadQuery {cq.__version__}; tolerance 0.2 mm, angular tolerance 0.4 rad",
                }.items():
                    write(f'<metadata name="{name}">{escape(value)}</metadata>')
                write('<resources><object id="1" type="model"><mesh><vertices>')
                for x, y, z in vertices:
                    write(f'<vertex x="{x:.12g}" y="{y:.12g}" z="{z:.12g}"/>')
                write('</vertices><triangles>')
                for a, b, c in triangles:
                    write(f'<triangle v1="{a}" v2="{b}" v3="{c}"/>')
                write('</triangles></mesh></object></resources><build><item objectid="1"/></build></model>')
        with ZipFile(pending) as archive:
            assert archive.testzip() is None
        pending.replace(TARGET)
    finally:
        pending.unlink(missing_ok=True)
    print("STEP bounds:", bounds)
    print("Mesh:", len(vertices), "vertices,", len(triangles), "triangles")
    print("Written:", TARGET, TARGET.stat().st_size, "bytes")


if __name__ == "__main__":
    main()

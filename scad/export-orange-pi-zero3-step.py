"""Generate the OpenSCAD display mesh from the Orange Pi Zero 3 STEP.

Run from the repository root:
    uv run --no-project --with cadquery==2.8.0 python scad/export-orange-pi-zero3-step.py

Preserve the STEP coordinates: PCB X=-25..25, Y=-27.5..27.5,
top Z=0, underside Z=-1.3. All components are included, without union.
"""
from pathlib import Path

import cadquery as cq

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / "sbc/orange-pi-zero3/pcb-assy_asm.stp"
TARGET = HERE / "orange-pi-zero3-step.stl"


def main():
    shape = cq.importers.importStep(str(SOURCE)).val()
    b = shape.BoundingBox()
    bounds = [b.xmin, b.ymin, b.zmin, b.xmax, b.ymax, b.zmax]
    expected = [-25, -27.5, -3.3, 25.95, 27.5, 13.81158]
    assert all(abs(a-b) < .001 for a, b in zip(bounds, expected)), bounds
    holes = set()
    for face in shape.Faces():
        if face.geomType() == "CYLINDER":
            cylinder = face._geomAdaptor().Cylinder()
            if abs(cylinder.Radius()-1.5) < .000001:
                p = cylinder.Location()
                holes.add((round(p.X(), 6), round(p.Y(), 6)))
    expected_holes = {(x, y) for x in (-22.573361, 22.489287)
                      for y in (-24.951563, 24.988647)}
    assert expected_holes <= holes, holes
    pending = TARGET.with_suffix(".stl.tmp")
    try:
        cq.exporters.export(shape, str(pending), exportType="STL",
                            tolerance=.1, angularTolerance=.2)
        pending.replace(TARGET)
    finally:
        pending.unlink(missing_ok=True)
    print("STEP bounds:", bounds)
    print("Mounting holes:", sorted(expected_holes))
    print("Written:", TARGET)


if __name__ == "__main__":
    main()

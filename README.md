<img src="assets/hemaform.png" alt="Hemaform" width="378">

A programmable modeling engine for physical design.

YES I KNOW THIS IS VERY BAD YET JUST LET THE CLANKER COOK

written in blood btw

![The Barcelona Pavilion, modelled and ray traced in Hemaform](assets/barcelona.jpg)

![The small court with green marble walls and the still pool](assets/barcelona-court.jpg)

![One frame as geometry, normals, albedo, direct light, indirect light, one sample and the final image](assets/barcelona-passes.jpg)

![Pulling a wall in 3D while the plan, dimensions and room areas follow](assets/studio.png)

![Plan, section and elevations of the pavilion at 1:100, exported by Hemaform](assets/barcelona-drawings.png)

## How it fits together

```mermaid
flowchart LR
    mouse[Mouse and keyboard] --> studio[Studio]
    assistant[Assistant] --> studio
    agent[Any MCP client] --> cli[Command line]
    studio --> engine[Hemaform engine]
    cli --> engine
    studio --> tracer[GPU path tracer]
    tracer --> engine
    engine --> drawings[SVG, PDF, DXF]
    engine --> models[IFC, GLB, OBJ]
```

The engine never touches a window or a graphics card, so the same building opens in Studio, in a terminal or through an agent.

## What one edit does

```mermaid
flowchart LR
    edit[Drag a wall] --> rules[Driven dimensions and relations follow]
    rules --> check{Still valid?}
    check -- no --> reason[Say why and snap back]
    check -- yes --> history[One undo step]
    history --> now[Plan, rooms and 3D index]
    history -. background .-> later[Sections, elevations and sheets]
```

Lengths are whole millimetres, so nothing drifts no matter how often a wall moves.

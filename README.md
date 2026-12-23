<img src="assets/hemaform.png" alt="Hemaform" width="378">

Parametric CAD and BIM where people, scripts and agents edit the same model.

YES I KNOW THIS IS VERY BAD YET JUST LET THE CLANKER COOK

written in blood btw

![The Barcelona Pavilion, modelled and ray traced in Hemaform](assets/barcelona.jpg)

![The small court with green marble walls and the still pool](assets/barcelona-court.jpg)

![One frame as geometry, normals, albedo, direct light, indirect light, one sample and the final image](assets/barcelona-passes.jpg)

![Pulling a wall in 3D while the plan, dimensions and room areas follow](assets/studio.png)

![Umbral House under the Bloodbath weather preset](assets/bloodbath.jpg)

![Umbral House: a perspective section with the cut in red over three furnished plans](assets/plate-house.png)

![The Barcelona Pavilion: plan with cast shadows above a section aligned to it](assets/plate-pavilion.png)

![Umbral House taken apart: roof, upper floors, structure, ground floor and site](assets/plate-axon.png)

![The Burj Khalifa with plans at six heights and the Barcelona Pavilion at its foot, at the same scale](assets/plate-tower.png)

![All 163 floors of the Burj Khalifa cut open](assets/burj-section.jpg)

## One model, no copies

Every kind of element is declared once, and so are the handles you drag. Views, exporters, the assistant and MCP clients read the same tables, so a new kind of element appears everywhere at the same time.

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    subgraph hands [Who edits]
        mouse[Mouse and keys]
        chat[Assistant]
        mcp[MCP client]
    end
    subgraph core [Engine, no window and no GPU]
        edit[One edit path]
        elements[(Element table)]
        grips[(Handle table)]
        rules[Parameters and rules]
    end
    subgraph eyes [Who reads]
        views[Plan, section, elevation, 3D]
        files[IFC, DXF, PDF, GLB]
        tracer[Path tracer]
    end
    mouse --> edit
    chat --> edit
    mcp --> edit
    edit <--> rules
    edit --> elements
    elements --> views
    elements --> files
    elements --> tracer
    grips --> views
```

## An edit touches what it changed

Moving a wall in a tower with 2,400 walls does not rebuild the tower. The slow drawings are redone by a worker while the last ones stay on screen.

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    drag[Drag a wall] --> driven[Driven dimensions follow]
    driven --> valid{Still valid?}
    valid -- no --> why[Say why, snap back]
    valid -- yes --> undo[One undo step]
    undo --> joins[Its joins and openings]
    joins --> refit[Refit the ray index in place]
    refit --> frame[Next frame]
    undo -. worker .-> sheets[Sections and sheets]
    sheets -. when ready .-> frame
```

## Light remembers

Bounced light is stored in cells on the surfaces instead of in the picture. Orbit the camera and the light is already there.

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    rays[One ray per pixel] --> sun[Sun, sky and lamps]
    rays --> cells[(Light cells on surfaces)]
    cells -- bounces of the last frame --> cells
    crowded[Table full] -. evict the oldest .-> cells
    sun --> clean[Edge aware filter]
    cells --> clean
    clean --> tone[Exposure and tone]
    tone --> outline[Selection outline]
```

## A 343 MB building in under a second

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    ifc[(IFC on disk)] --> map[Map, never copy]
    map --> cut[Scan chunks in parallel]
    cut --> guess{Chunk began inside a string?}
    guess -- yes --> rescan[Rescan that chunk]
    guess -- no --> offsets[Entity offsets]
    rescan --> offsets
    offsets --> level[Tessellate level by level]
    level --> shared[Repeated parts share one mesh]
    shared --> cache[(Cache for next time)]
```

Lengths are whole millimetres, so nothing drifts no matter how often a wall moves.

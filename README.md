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

## A solid is a pile of convex pieces

Cutting a part means clipping each piece by the flat sides of the tool, so holes, joins and intersections are all the same operation. Every face carries the name of the feature that made it, so a fillet finds its edge again after the sketch changes. Curves are flattened into facets.

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    sketch[Sketch and constraints] --> sweep[Extrude or revolve]
    sweep --> cells[(Convex pieces)]
    tool[Cut, join, intersect] -- one clip per flat side --> cells
    fillet[Fillet between two named faces] --> found{Do they still meet?}
    found -- yes --> blend[Round that edge]
    blend --> cells
    found -- no --> say[Say which feature broke]
    cells --> skin[Merge flat neighbours into faces]
    skin --> step[STEP]
```

## The file holds decisions, not results

A wall is saved as a position, a length and a thickness. Solids, rooms, areas and drawings are worked out again from there. An id is never used twice, so a dimension or a program always points at the same wall.

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    subgraph saved [Saved]
        elements[(Levels, walls, openings, items)]
        types[Types and components]
        logic[Parameters, rules, programs]
    end
    subgraph derived [Worked out]
        solids[Solids]
        rooms[Rooms and areas]
        index[Ray index]
        drawings[Drawings]
    end
    types --> elements
    logic --> elements
    elements --> check{Ids, hosts and sizes fit?}
    check -- no --> refuse[Refuse the edit]
    check -- yes --> solids
    elements --> rooms
    solids --> index
    solids --> drawings
```

## Agents ask, they do not load

An agent reads an outline, queries what it needs and gets back only what changed. Counting the walls on one floor of the Burj Khalifa went from 224,364 tokens to 15.

```mermaid
%%{init: {'theme':'base','themeVariables':{'primaryColor':'#4a060c','primaryTextColor':'#ffe8e4','primaryBorderColor':'#ff3b4e','lineColor':'#c1121f','secondaryColor':'#7a0a14','tertiaryColor':'#1c0305','tertiaryTextColor':'#ffb3ac','tertiaryBorderColor':'#7a0a14','clusterBkg':'#1c0305','clusterBorder':'#7a0a14','titleColor':'#ff8a80','edgeLabelBackground':'#2a0407','fontFamily':'monospace'}}}%%
flowchart LR
    agent[Agent] -- outline or query --> model[(Model)]
    agent -- short program --> fresh{Same revision?}
    fresh -- no --> again[Read again]
    fresh -- yes --> copy[Run on a copy]
    copy -- error --> line[Reason, nothing saved]
    copy -- fine --> model
    copy --> diff[What changed and new warnings]
    diff --> agent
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

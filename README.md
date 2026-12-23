<img src="assets/hemaform.png" alt="Hemaform" width="378">

Parametric CAD and BIM where people, scripts and agents edit the same model.

YES I KNOW THIS IS VERY BAD YET JUST LET THE CLANKER COOK

written in blood btw

![The Barcelona Pavilion, modelled and ray traced in Hemaform](assets/barcelona.jpg)

![Umbral House under the Bloodbath weather preset](assets/bloodbath.jpg)

![All 163 floors of the Burj Khalifa cut open](assets/burj-section.jpg)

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

# Standard labels

| Name | Color | Description |
| --- | --- | --- |
| bug | d73a4a | Something isn't working |
| enhancement | a2eeef | New feature or request |
| documentation | 0075ca | Improvements or additions to documentation |
| question | d876e3 | Further information is requested |
| ui | 1d76db | Layout, styling or display |
| accessibility | f143ab | Barrier affecting people with disabilities |
| test | 0e8a16 | Tests and verification |
| refactor | fbca04 | Restructuring without behavior change |
| chore | c5def5 | Config, tooling and upkeep |
| security | b60205 | Security-related, with no sensitive detail |
| priority: high | b60205 | Do first |
| priority: medium | d93f0b | Do soon |
| priority: low | 0e8a16 | Can wait |
| needs info | d4c5f9 | Waiting on the reporter |
| blocked | 000000 | Waiting on something else |

Add up to 5 `area: <name>` labels based on the repo's real modules. Drop `ui` and `accessibility` if the project has no interface.

Create a missing label with:

```bash
gh label create "<name>" --color <color> --description "<description>"
```

Never delete or recolor an existing label unless the user asks.

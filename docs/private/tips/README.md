# Tools, tips, links
Here comes usefull tools, tips, links, etc.

## Tools

### Mermaid
Mermaid is a tool that allows us to create flowcharts, graphs, diagrams, Gantt charts, etc.
* The [live mermaid editor](https://mermaid-js.github.io/mermaid-live-editor) to check your work!
* [GitHub's Mermaid overview](https://mermaid-js.github.io/mermaid/#/)
* A [CSS color bank](https://www.rapidtables.com/web/css/css-color.html) to add color to your charts.

### MkDocs
To host this documentation yourself run:
```
git clone https://github.com/excalibur-enterprise/docs.git
cd docs
docker run -v $(pwd):/docs -p8000:8000 squidfunk/mkdocs-material serve -a 0.0.0.0:8000
```

Then point your browser to:
```
http://127.0.0.1:8000
```

### ESLint
Setting ESLint is described in [this](ESLint/README.md) page


### GitHub API example

```shell
#!/bin/bash
# https://developer.github.com/v3/

TOKEN="REPO_OWNER_TOKEN_GOES_HERE"

REPO_OWNER="excalibur-enterprise" # USER OR ORGANIZATION
REPO_NAME="liqd-option"
COLLABORATOR="chlastaldo" 


# List all collaborators of repository
curl -H "Authorization: token ${TOKEN}" https://api.github.com/repos/${REPO_OWNER}/${REPO_NAME}/collaborators

# Add admin access to user
curl -X PUT -d '{"permission":"admin"}' -H "Authorization: token ${TOKEN}" https://api.github.com/repos/${REPO_OWNER}/${REPO_NAME}/collaborators/${COLLABORATOR} 

# Delete user access
curl -X DELETE -H "Authorization: token ${TOKEN}" https://api.github.com/repos/${REPO_OWNER}/${REPO_NAME}/collaborators/${COLLABORATOR}
```


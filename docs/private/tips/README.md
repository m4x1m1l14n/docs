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

### Semantic versioning in npm
![obrázok](https://user-images.githubusercontent.com/9090599/109687304-662ba280-7b83-11eb-9418-248d1a9f872a.png)

**Note** that the rules apply to versions above 1.0.0 and not every project follows semantic versioning. For versions 0.x.x the caret allows only patch updates, i.e., it behaves the same as the tilde.

![obrázok](https://user-images.githubusercontent.com/9090599/109686902-00d7b180-7b83-11eb-88da-da63c0a0e299.png)

**Note** that caret(^) and tilde(~) updates are not working if the "latest" tag is not properly set. To fix "latest" tag in github npm repository you have to re-publish last version package using
```npm publish --tag=latest```


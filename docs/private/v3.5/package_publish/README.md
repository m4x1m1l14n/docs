# GitHub package publish tutorial for v3.5 

This tutorial briefly describes process of publishing packages for Excalibur v3.5. 

## Merge devel to master
All development is contained inside `devel` branch. Publishing release is done using `master` branch, for this reason it is necessary first to merge changes from `devel` to `master`. After this it is possible to create release.

1. Create pull request from `devel` branch to `master` branch
2. Check commit messages for important changes
<img align="center" src="images/devel_master_pr.png" style="margin:0 auto; display: block;">

3. Write those important changes from commits to release notes using following naming convention (leave unused fields blank):
```
## fixes
* Fix a
* Fix b
* Fix c
## features
* Feature a
* Feature b
## improvements
* Improvement a
```

4. Set title to: `Release vx.x.x`
5. Merge

## Create release

After successful merging of `devel` to `master` it is time to create release:

1. Open current releases (github page of particular repository)
<img align="center" src="images/releases.png" style="margin:0 auto; display: block;">

2. Click on `Draft a new release`
<img align="center" src="images/draft_new_release.png" style="margin:0 auto; display: block;">

3. Set appropriate settings (`master` branch, version, notes) according to following picture and click `Publish release`
<img align="center" src="images/publish_release.png" style="margin:0 auto; display: block;">

4. Check if new version of release was published
<img align="center" src="images/check_releases.png" style="margin:0 auto; display: block;">


TOOD: order of package publishing

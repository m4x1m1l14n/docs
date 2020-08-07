# Playground
This document shows some examples of how to create content in MD, it also contains some notes as room for improvement.


## Example of using lightgallery-markdown plugin
[lightgallery-markdown](https://github.com/mementum/lightgallery-markdown) is used to create zoomable pictures

MD format
![!Description](https://unsplash.it/1200/768.jpg)

HTML format created from MD
<p>
  <div class="lightgallery">
    <a href="https://unsplash.it/1200/768.jpg?image=250">
      <img alt="!Description" src="https://unsplash.it/300.jpg?image=250" />
    </a>
  </div>
</p>


## Examples of TOC & linking
Following shows some content linking

[Table of Content Example 0](table-of-content-example0.md)

[Table of Content Example 1](table-of-content-example1.md)

[Table of Content Example 2](table-of-content-example2.md)


## Examples of XCLBR manuals
Examples of unfinished XCLBR documentation in MD/HTML format

[Excalibur Client Installation Manual Version 3.3.3](../v3/xclbr-client-installation-manual-EN-v1.0/README.md)

[Excalibur Enterprise Roles Description Version 1.4](../v3/xclbr-enterprise-roles-description-EN-v1.4/README.md)


## MkDocs shortcommings
- two README.md files are required: one in main repo for displaying on GitHub, another in docs folder for working winth MkDocs
- current workaround is to maintain only simple README.md in main repo which links to full README.md in docs
- use either README.md or index.md in docs folder
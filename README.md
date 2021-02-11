# Description
Ambition of this repository is to consolidate every available documentation and describe every part of development process. Documentation is divided to **Public** and **Private** part, see [docs/README.MD](docs/README.md) for furher info.

# Usage
1. **clone repo**
```
git clone https://github.com/excalibur-enterprise/docs.git
cd docs
```

2. **a) edit private part**
```
./serve_private.sh # start script to serve docs (check via: docker ps)
./docs/private     # location of files to edit
```

2. **b) edit public part**
```
./serve_public.sh   # start script to serve docs (check via: docker ps)
./docs/public	    # location of files to edit
```

3. **check changes via web browser at: localhost:8000**

# Deployment
After commit changes are available here:
1. [public](https://docs.xclbr.com)
2. [private](https://xclbr-private.herokuapp.com/login)

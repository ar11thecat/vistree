# Ready to vistree?
It's a simple bash script that helps visualize the file tree inside a directory.\
If you ever found yourself stuck in an infinite loop of `ls` and `cd` and `ls` again, this is the tool for you!

### how to install
Start from the directory where you have the `vistree.sh` file:
```
chmod +x vistree.sh
sudo mv vistree.sh /usr/local/bin/vistree
```
Now your ready to go!

### how to use
Just `cd` to your branchy directory and type:
```
vistree
```

### example output
```
~/deBruijnAssembler$ vistree
├── .git
│   └── ... [11]
├── .gitignore
├── data
│   ├── aromatase_aa.fasta
│   └── aromatase_dna.fasta
└── src
    ├── __pycache__
    │   └── ... [6]
    ├── graph.py
    ├── main.py
    └── utils.py
```

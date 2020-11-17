# Fuck RP
This is a simple utility that can generate Dominions 5 mods which remove the RP cost from all units, leaving commanders and mages (hopefully) unaffected.
It scans the dom5inspector database for all units which are listed as troops and spits out a mod with a bunch of `#rpcost 0` entries.

## Usage

```
> git clone https://git.sr.ht/~moggers/fuckrp
Cloning into 'fuckrp'...
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 6 (delta 0), reused 0 (delta 0), pack-reused 0
Unpacking objects: 100% (6/6), 2.83 KiB | 2.83 MiB/s, done.

> cd fuckrp/

> git submodule init
Submodule 'dom5inspector' (https://github.com/larzm42/dom5inspector) registered for path 'dom5inspector

> git submodule update
Cloning into '/home/matthew/git/fuckrp/dom5inspector'...
Submodule path 'dom5inspector': checked out 'b2b51d727ce2fd74969b3d6571c8fa2cb0cee538'

> ./generate.sh ./dom5inspector/ > fuckrp.dm
```

After doing the above you should have a file called fuckrp.dm, you should know what to do with that.

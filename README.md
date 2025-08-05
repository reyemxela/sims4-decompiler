# sims4-decompiler

## About

In order to develop mods for The Sims 4, you need to reference the python files included with the game (in the `base`, `core`, and `simulation` zip files).

Of course, EA, ever benevolent to their playerbase and modders, don't actually provide these files in an uncompiled form, forcing you to decompile the .pyc files yourself.

There are several Python decompilers out there, but it seems like the most common one to use is [unpyc37](https://github.com/andrews4s/unpyc37), at least for The Sims 4.

Oh yeah, and you need to run Python 3.7.0 specifically.

Because of how finicky it can get trying to run old Python versions, I whipped up this container image to have a stable way to decompile files as needed.

## Running

Pretty simple. For Docker:

```bash
docker run --rm \
  -v /path/to/pyc/files:/files \
  ghcr.io/reyemxela/sims4-decompiler:latest
```

...or Podman:

```bash
podman run --rm \
  -v /path/to/pyc/files:/files:z \
  ghcr.io/reyemxela/sims4-decompiler:latest
```
*Note: the `:z` on the bind mount is only needed for SELinux systems*

The only thing you need to change is the path to where your .pyc files are located.

## Notes

At the moment, the script is very simple, and it just recursively finds any .pyc files under the target folder and decompiles them "in place" (so you'll end up with the .pyc and .py files next to each other), overwriting any previously decompiled files.

The script also attempts to detect the user/group ownership of the target directory to keep permissions simple.
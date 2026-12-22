# rpmbuilder

rpmbuilder is a container image to build RPMs from a spec file.

## Usage

```
mkdir -p src out
cp *.spec src/
podman build -t rpmbuilder .
podman run --rm -it \
    -v "$(pwd)/src:/src:Z" \
    -v "$(pwd)/out:/out:Z" \
    rpmbuilder
```

## License

rpmbuilder is licensed under the GPLv3. See COPYING for more information.

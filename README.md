# epubify

tool i use to send books i download off libby as epubs to my nook.

```
make install
epubify -h
```

simple as.

NOOK_DIR is hardcoded to my own path btw.

libgourou is a dependency. It must be downloaded, compiled and acsmdownloader must be added to $PATH with the libgourou.so available

adept_activate -u user -p password also needs to be run to activate account

TODO: add adept_activate to script?
# ESRgo Debian Package Showcase

Two small architecture-independent Debian packages demonstrate how to ship a command-line tool and its optional example data separately.

| Package | Contents |
| --- | --- |
| `esrgo-course-catalog` | Lists example course titles and shows their suggested study order. |
| `esrgo-course-examples` | Supplies the fictional course data used in the demo. |

## Try the demo

Download both `.deb` files from the [latest release](https://github.com/ESRgo/deb-package-showcase/releases/latest). From the download directory on Debian or Ubuntu, run:

```sh
sudo apt install ./esrgo-course-catalog_0.1.0_all.deb ./esrgo-course-examples_0.1.0_all.deb
esrgo-course-catalog list
esrgo-course-catalog order
```

The catalog also accepts `--help`. Installing the catalog on its own lets you see the missing-data message. To try your own catalog, set `ESRGO_COURSE_DATA` to a TSV with three columns per row: an increasing positive study step, a course ID, and a title.

## Build from source

Run `sh build.sh` with `dpkg-deb` installed. The two packages are written to `dist/`.

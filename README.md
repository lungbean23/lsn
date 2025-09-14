# lsn — inline xattr notes in your `ls`

`lsn` lists files/dirs and shows a short, out-of-band note stored in an extended attribute next to each entry. Notes live in xattrs, so they don’t clutter your repo and can travel with files when copied with xattrs preserved.

- Default xattr key: `user.lsn` (override with `LSN_KEY`)
- Write/delete notes for files or directories
- Filter to only entries that have a note
- Recursive listing
- Includes man page and Bash completion

## Install (Fedora via COPR)

```bash
sudo dnf copr enable lungbean/lsn
sudo dnf install lsn
```
## Install from source
- sudo dnf install -y attr bash-completion
- sudo make install

# open a new shell (for completion), then:
- lsn --help
- man lsn

## Usage
# list a directory (default: .)
- lsn path/to/dir

# write a note to a file or directory (prompts if NOTE omitted)
- lsn -w path/to/file "Short note"

# delete a note
- lsn -d path/to/file

# only show entries that have a note
- lsn -n path/to/dir

# recursive listing
- lsn -r path/to/dir

## Preserve notes when copying
Extended attributes aren’t always copied by default.
rsync -aX src/ dst/
cp -a --preserve=xattr src/file dst/
tar --xattrs -cpf archive.tar src/ (and --xattrs on extract)
## Shell completion
Installed to /usr/share/bash-completion/completions/lsn on Fedora. If needed:
```bash
source /usr/share/bash-completion/completions/lsn
```

## Man Page
```bash
man lsn
```
## License
- AGPL-3.0-only — see LICENSE.

## Project
- COPR: https://copr.fedorainfracloud.org/coprs/lungbean/lsn/

#! /bin/sh

## To be used for curl -fsSL https://install.nekernel.org | sh

echo "==> NE.APP: WELCOME TO THE NEANT CANARY PDK."
echo "==> NE.APP: INSTALLING PDK..."
echo "==> NEW: ANT IS NOW AVAILABLE AS A STANDALONE OS DISTRIBUTION AND PDK."

echo "==> COMING SOON: ANT AND NEANT DRIVERS REPOSITORY WILL SOON BE AVAILABLE."

ARCH=x64
PROFILE=release-efi-pc

SRC=neant
KRNL=krnl
NEBUILD=bld
NCC=ncc
FLAGS=clone
DIST=src-${ARCH}-${PROFILE}
GIT=git

mkdir ${DIST}

${GIT} ${FLAGS} https://github.com/nekernel-org/${SRC}.git ${DIST}/${SRC}
${GIT} ${FLAGS} https://github.com/nekernel-org/${KRNL}.git ${DIST}/${KRNL}
${GIT} ${FLAGS} https://github.com/nekernel-org/${NEBUILD}.git ${DIST}/${NEBUILD}
${GIT} ${FLAGS} https://github.com/nekernel-org/${NCC}.git ${DIST}/${NCC}

cd ${DIST}

echo "==> DONE."

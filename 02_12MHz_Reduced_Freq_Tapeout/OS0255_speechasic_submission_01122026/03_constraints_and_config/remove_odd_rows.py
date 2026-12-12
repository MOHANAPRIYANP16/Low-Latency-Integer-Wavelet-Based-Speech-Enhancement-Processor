#!/usr/bin/env python3
"""OpenDB script to remove odd placement rows for SCL 0.8um NWell/Diff DRC compliance."""

import odb
from reader import click_odb, click


@click.command()
@click_odb
def cli(reader):
    rows = list(reader.block.getRows())
    before = len(rows)
    for idx, row in enumerate(rows):
        if (idx % 2) != 0:
            odb.dbRow.destroy(row)
    after = len(list(reader.block.getRows()))
    print(f"[INFO] RemoveOddRows: {before} -> {after} rows kept")


if __name__ == "__main__":
    cli()

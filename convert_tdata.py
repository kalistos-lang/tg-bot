#!/usr/bin/env python3
"""
Converts a GramJS/Telethon StringSession → TDesktop tdata folder.
Called by server.js after a successful login.

Usage:
    python3 convert_tdata.py <session_string> <output_dir>

Requires:
    pip install opentele telethon
"""

import sys
import asyncio
import os

async def convert(session_string: str, output_dir: str):
    try:
        from opentele.td import TDesktop
        from opentele.tl import TelegramClient
        from opentele.api import UseCurrentSession, CreateNewSession
    except ImportError:
        print("ERROR: opentele not installed. Run: pip install opentele telethon")
        sys.exit(1)

    os.makedirs(output_dir, exist_ok=True)

    # Build a Telethon client from the StringSession (GramJS sessions are compatible)
    from telethon.sessions import StringSession as TelethonStringSession
    client = TelegramClient(
        TelethonStringSession(session_string),
        api_id=int(os.environ.get("API_ID", "0")),
        api_hash=os.environ.get("API_HASH", ""),
    )

    await client.connect()

    if not await client.is_user_authorized():
        print("ERROR: Session is not authorized")
        sys.exit(1)

    print("Converting to tdata...")
    tdesk = await client.ToTDesktop(flag=UseCurrentSession)
    tdata_path = os.path.join(output_dir, "tdata")
    tdesk.SaveTData(tdata_path)
    print(f"SUCCESS: tdata saved to {tdata_path}")

    await client.disconnect()

if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python3 convert_tdata.py <session_string> <output_dir>")
        sys.exit(1)

    session_string = sys.argv[1]
    output_dir = sys.argv[2]
    asyncio.run(convert(session_string, output_dir))

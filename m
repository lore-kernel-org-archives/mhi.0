Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204139;
	b=C2+hKs1wAkDC0lqbzSdLEnBJrKx5KCvrc+ylu95DpL+F8DnNrFfDrhn1ylbhOSHA77n8
	 DZbNcsAsH5C4fhh1PMxZL7DPR862acDpHWftXWUqTwXEo59Szp0fozyPmiCSTOzkrc0JF
	 5D1PHwVhtOwMafj/uB38yaWKxNJ0PTEnD1f3wf+J6rX0wo0JOF2pNDso9hnwFRdIO43KV
	 ASUrF2c2s09p2vrQB314d+2CiAu4i11dXYkPLnfdrswi+8rhD5GGFpHDEBH7wPEpKuzAJ
	 Vkz3c+8KhS7pyFuXeIruw9OxAFlT2oPSk99/vKHC2yPTCHYpeWX7H2JyzihLoNq+wfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
	b=nAClj5YSxBkcLlRG34stBS2PtorUxDS1KM0G+SFWePnBAekehb1E4UFy+1kSIAU2LX+2
	 BO8s0ud6ikcxdS0VK+cGs7kjdmr8gO14STcRimjZXNxi2p4y8LLr4mX6e6Ad8qB/B6sb5
	 abyXqpTxFoSgD36V1X4IgrVibBTPv/TKYQOdll9FEoMfrSO/2VTIIbbxREykniDehu7dh
	 bXXMfHTC0pPQzN5kmcgLs9cHsZMl2t68kItv4NGYEs+zBmJSBRZYSMy5mscrnPbcCaSEM
	 DkD9BtqfeW4oJ7dtXMq5C5mE7hTNsR+qMqCiAsi5D5tlNXmYFJjxbJON+Kox4aC2wmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQ4GDop9;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1EE606A329
	for <mhi@lists.linux.dev>; Sun, 13 Dec 2026 23:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1EE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQ4GDop9
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce12248de51so1018351a12.0
        for <mhi@lists.linux.dev>; Sun, 13 Dec 2026 15:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204139; x=1797808939; darn=lists.linux.dev;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
        b=hQ4GDop94emOpT7wM4t/ezzlqseEdeXd8EtczOtF1uyad4YcB1kLYBUgcCJ/Gefab5
         nt/H9kFUG77fbrlqN6SePtsj7URQzacgc2Uqc2vvt5yQvYX03ZDv6/OHxy8sFeksFX+i
         6WLA/Evv0r6I7RlP5umQIGjvkPwy9cUV/HFdHFsfv+Z367sPa9P4/Au5Ls1ghRkiFhZr
         XAbwkyGu10M/JKF1OloXkQpSxe63GmndGIUlmrZkGmNF/RUjYuMCDXFF45tamqYKjbG0
         2lEOfZiV4QOaJSiZQ9fKfMCZhZw8EXHLlT9YcsSTrqOsRkt5O5TGJsk6NboU6cjVxLer
         0TxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204139; x=1797808939;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lKB1+yTK4vr7fUu79Pfw3dUo4ISrwwBLfDhBJ+1xO/w=;
        b=WAW+srHjW6gq2lodkEPC++UozjmBtFAQ9Ix+GpYdU5HqLz50cDpraRJ74I2KMPSxXg
         W9GuW89q1Bt4vGDeU0nK2gcEjKcncTpHoDmKUs/2ebqfVe9kBs1PdhkiVbAq7raNxX7z
         5grEbOMNbuC9Xu5UfNcPDRTmv60XSaxBqfYSOdc2KjPJ+NUN3hzT2PAdTEQyZCgwlpKW
         qA4L20GdybMTSS7t66wP5opISH0GOCzaItoFA/UG8FJV/s7qvq2yPH8usomCFtcAXC31
         SLmAeEHp/5zAlBqkDmvuRTgtxvBKq72Z3w+vobkAWuRF1kXTqpj3a2t7ygKxUu3uqXR5
         FocA==
X-Forwarded-Encrypted: i=1; AL+hErHH/BqGIHdi40YdVoiuoCRPgj26cp6HpDJhRFb3SbFrsEmsO0UBDgRLq4N0RQTqlvvnOwY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8qYJSU09HGwDIhRLPkLEtOl7IrSILfnLlT9EzsERR0+zBhRrx9
	7RrZYMfOKRG+KT3HD4Rh9CmAcyfPuiprC+pYAkQy44vHK/pBG1pF9vJW
X-Gm-Gg: AZFdTZcna4bdYD3+WntJBKOmWo/LctrC/GUOey3nco4S/SOx0gB+iCMHOFGBVtTvgWR
	85IMDuzTwMxlLht27oDyko/PmV4m7X0OSAA3tmP+NaLVN1kKc9065uWq3HVa2y7v/lJ4OTDidsa
	si/n6qF9wBiDrRTSmOQmkJ413W+TLdyJTf8DEk9Ksd4AOnMU53m5y8KLGfykZy2OBXjfnOTcXfz
	oLrLGrpuDakVWdW2AV1TpWEbFTl/bnzwmmQYUg2HHbagBf71r6kISYEmjfluAkOCVsGpMMrGLI8
	Roobr73n0w1G6K5hyW8Wr/8+B0QBahJg+glIBz+wQClm1YzieJgnYpzjQxVoCIPZYAYG1dmwhew
	qdSHaO73pvxXT9gGtcJe2tC7pjZgroJ3YNsc/sDzb71+58NWMyxLgS1RBoIspduBYZ+AblVvgC+
	g342b9Fh2fL62nequrfpe9LZ/Ml+AMPWMQplDef0bSUSE7wUuIrDyP+ZAOxDuAcYSuzh7ShA6WS
	LEBahJsIB2UARSLlKE5j0iAd9TYasvfR9f17B4tAaz2GEw/a61Kpep6cMD80k2NCSuiR5ZTi6LS
	5E7tt92PjI9zt8LWjxLKpizf+fACk0X2u8SjjquTaU5q3tEBw6WaPyMDXo8vf+E0mZ4iZnBg7yU
	+FNwcdMiOEwV3HYdnRQc=
X-Received: by 2002:a05:6a21:e10f:b0:3fa:f6c0:3304 with SMTP id adf61e73a8af0-42340b2cb49mr3783333637.16.1797204138520;
        Sun, 13 Dec 2026 15:22:18 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:158:7bfb:5e53:be36:4fe4:d14d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbb6e769sm1767772a12.4.2026.12.13.15.22.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:22:18 -0800 (PST)
Date: Mon, 14 Dec 2026 06:22:10 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261213232210.DWr8d%mhudan21@gmail.com>
In-Reply-To: <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list

Hi Steve,

I ran both of the doorbell probes you asked for on the IPQ5018 /
RG520N-EB board, on a 128-entry IP_HW0 ring with burst mode on. Short
answer: the stall reproduces, and neither doorbell brings the downlink
back. It is not the db_mode wedge you found on the RM500Q-AE.

Numbers first, because the stall has become rare here: roughly 65 GB of
sustained single-stream downlink across two days produced four stall
events, every one of which cleared on its own after about 40 s. In
October the same configuration wedged after 30-43k packets and needed a
modem reset. Rate is not a simple trigger either - the cleanest runs
were also the fastest.

State at the stall, consistent across the three instrumented captures.
These registers are from the last one:

  IP_HW0(101)   rp 0x100424135f0  wp 0x424131d0  db 0x42413260
  event ring 5  rp 0x42475ae0     wp 0x42475ad0  db 0x42475ad0
  M0 / Device Active / MISSION MODE
  nothing in dmesg - no AER, no SSR, no SYSERR

db covers wp on the uplink hardware channel too (in an earlier capture
IP_HW0(100) had db exactly equal to wp).

db covers wp on both hardware channels, so the host had rung the
doorbell for everything it had posted. The DL event ring is empty - host
rp one element past device wp - and its doorbell already holds that same
value, so the device was not short of room to post completions either.
That is the opposite of the D50 picture, where the last doorbell covered
a single buffer with db_mode cleared.

Probe 1, the channel doorbell. Written by hand with the context wp,
upper word first then lower: nothing in 15 s, and zero DL event-ring
interrupts in 18 s (IRQ 45 normally runs at ~140/s here). A trickle of
94 packets arrived at second 11 of the following window, which is the
freeze starting to clear, not the doorbell working.

Probe 2, the DL event ring doorbell. Nothing in 15 s either, with the
link verified still frozen immediately before and after the write.

So no host-side doorbell restarts this. The device stops on its own and
comes back on its own.

One methodological note, because it nearly cost me the right answer and
it would bite anyone repeating this. My first event-ring capture looked
like a cure: the downlink came back 3 s after the write, and DL event
interrupts went from +0 over 18 s to +197 over 3 s, with the event ring
advancing by exactly those 197 events. Very convincing - except the
write had landed about 50 s into a freeze that self-clears at about 40
s. When I re-ran with the event-ring doorbell poked 3 s after detection
instead, far from that window, the same register did nothing at all for
15 s. The revival was the self-recovery landing inside my poke window.
If you test this on the D50, it is worth poking early and keeping an
untouched control, because at 40 s the coincidence is easy to collect
and hard to see.

Two details worth passing on. The channel doorbell registers read back
zero on this device even when everything is healthy - with traffic
flowing, CHDB(101) read 0x00000000 while the host's own db_val was
0x431797f0 - so a zero read at a stall is not evidence that the write
was lost. And the MHI endpoint here runtime-suspends 2 s after the
downlink goes quiet (autosuspend_delay_ms=2000), so by the time any
probe runs, the device has already been through M3 and back to M0.
mhi_pm_m0_transition() rings every event ring doorbell on that resume,
and it did not restart the downlink either, which I cannot explain yet.

I have not run the 128-entry ring with burst mode off. With four events
per ~65 GB a clean soak would not mean much on its own, and I would
rather not report it than report it thin.

Thanks,
Muhammad Huda Nugroho

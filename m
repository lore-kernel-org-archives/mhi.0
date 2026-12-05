Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513117;
	b=WAFWdaeLdmMW6GVmNUiI20NU7AxwRTGPRcTO+pvMq8zsaOCpyiCnVhwiFiLxo8nfS2rl
	 FAh6BFVa8dyLOJMCuuPegPze9hFp4hp9eJMuaUG6+YlBdMu0CrFM+lcs83DWBuAs4MDKo
	 X47twJEwqAdTvNFN0YzynwHL/i5fVcCGwwhPqKkzYkhlcnlzmDp8x6d+I59w/F36VFVXL
	 dqhRor9mbKnjap+2ooQEkwdHk1COSJm3D5ViHq9NJEMl3fSOr5RgXyR4LfyuQP/SKXDlV
	 6tdLpM/j5WpGHV/DV7VA/ixuDYrteBHgkmT8TRmK0ZVOSFu3SV07C9Tqs+IC0WmCVeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:User-Agent;
	bh=h1GGWBKiRK8k/8yS8I/Ebmgiy0mLTgZ25avWy3Tmj30=;
	b=aZj27kRfgfjIH7vAXR7+Zo5s8l1ltlTC9XxR35v5Wlvkyxh8AIHfd7S6pIEWPeYUhemv
	 GQz0GTwiULFFUOYbS+pGVpfxmbe0jsgY2RW6AHYPUC4w0IAvDOnK4DZfOWMUP4HaKL4Dn
	 BhxWJzHhOl4wd0C+LdJuLfhx1NQAOTytFEa3c3B/YGXcDDA6TfM9lKBlZoSNdGB5mM1bx
	 mC+8RDs862HG1alKMo0afbzHM30JPUvQb/NyxNL4FMfOdnA5Jx56bkgHtrotg04PWfX5h
	 sBTDa3si9fit4TuauWLya0nlsR3CP+sOsirU2oG61KRmoQ+M1I6P/bh3WMLP7Df9l+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOOeLdUN;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B85606A32F
	for <mhi@lists.linux.dev>; Sat,  5 Dec 2026 23:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOOeLdUN
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso1941796a91.1
        for <mhi@lists.linux.dev>; Sat, 05 Dec 2026 15:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513117; x=1797117917; darn=lists.linux.dev;
        h=user-agent:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h1GGWBKiRK8k/8yS8I/Ebmgiy0mLTgZ25avWy3Tmj30=;
        b=XOOeLdUNmdl4jEfBlHJNGhc9VrMJs2DoGcBn0NSjyvsKffB49Oifw6VAqA3OhaWwDB
         trEAUfmbqQklttgGMi2DnospBekliabZCUA96QQZbaRT2kvsc3QJq3b+aKd3yV2egh1s
         9r3lqVuhXslJRMDxoS2ggDCuMn844uepszIw9m3uFjhLjaAeUcj8qzQKWrVp0EZyTXx4
         b5wXJ6e9W8tI49Fy8bl+R8O1b9hpL2xsiuN30jfjjkJpjQpaN5G3dAgNq0ISOuOBTXJ/
         dLU+dbI0bc8zdozl/Rt0E9Yyg0hEFaRbt7c+KPFBLaqmq4N5i5Foesw7khBuRmKg9ybN
         TVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513117; x=1797117917;
        h=user-agent:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1GGWBKiRK8k/8yS8I/Ebmgiy0mLTgZ25avWy3Tmj30=;
        b=nSMq38iDtT7VVf354xhehh443I4j9cLLx9NBQLf/ru+foSQZjHdr+slrc7kieTmkGr
         zz5cUpKQp84yhVgii4aF9MzVYXAq9m+1ym/3jpFTV4jdm3ejhGq1DNZ7WceBgwvWr2vS
         0rEhkr+vc8ttDRDSz6+qsPIwLbOxi8v4EXtHyEw8p4O9KfsT/JfPYZ4HQkSZcJth97M9
         pm+rZj5Y10Q7SjsRwlmywaw9ax4v83sFzIjQ037DJC0NAJkEO84nKa/fersBYFaSd4aA
         xDzICx8q1hShRzJB2uPDH+5VMzHhle713nbsddK44sJ6CQ23MovUGDoFRXHN1yPS7AhB
         Xt0Q==
X-Forwarded-Encrypted: i=1; AL+hErGTM7gu67naa+SsQCMA4ue99WR5sVSW386r/eAEuuGHRUdp4e19NvqBGKc1uE9OdEnkF1c=@lists.linux.dev
X-Gm-Message-State: AB4q+uHVe9iSHGTOWc8acOWUhZ9Xux5UzyI9xQ28pFA0/OgIVht72PFD
	BuUjARnYoVE2V56azBWQFo7fRQWEdty2402CC5rwROr8TYN/E3IzBuUc
X-Gm-Gg: AZFdTZdjaUYU4KT/R5lnbtyBtsIhRoT/3JVdax4Ri9Il2cZDKWIG7WYfoJCVG9Avnmw
	FDXY1RmlDo5+TGx+7iwWb5tsUum7JUnRxtpaq2J276Y6nktrlQjKgwZwXegF5QLmoZkJ2c9eC6E
	LssA7oZttuafqSIds9VP+8n9arOSwOnWALeFFyExZI+gbRLdwmGeYfcJ1jCci2yuTSyU0qGmFLG
	6Z8Fssopu6GoYC/KQqNthPX8Q0b5AdmWBE8Jltj/jw+V/xCINpLhKVEEe+yACKuz0/IUNFoizCP
	JgqQeRd+Sb8NXqRAiR9zgOUY/X+S+62uYLnuIycVHuj7J8NTCUnDVYv3ywPrMESGixSCgYM6NWh
	VuCxiWJvZuCTRnDJhMFCcwFlNsSnBkhY6IgWKz8CYXBu5RAMbqOBH/1Ru6ud1/Itx3NDo5oMCxh
	c83xqj6Rd0Y5l0B2SoDCNaGqMWvWXFD57+cvOoo/XFfQPdEZGcJA1dOG1TtwIq3kX57uJTriXNK
	e6YqBbNdO0dZmkA+01u2nTy50k94Xb0RC2rdYwLiQ3GXgsxWbF17+rHQMbxl+9VBvGiC6vyoMS7
	qVTTuwWRwRG6AHQabg53VVuOZbKNlp5QELz9D2kZsXs/wdV6XbZXe+jjeJUiFA/lbm8ddY7xTib
	hLATzFnFTa/sIKZw0wA==
X-Received: by 2002:a17:90b:5306:b0:3a4:7195:ecba with SMTP id 98e67ed59e1d1-3b5e063169cmr3678152a91.20.1796513116615;
        Sat, 05 Dec 2026 15:25:16 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1b2:7178:4a34:8170:1f5d:d8ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc732b1sm10181768a91.16.2026.12.05.15.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:25:15 -0800 (PST)
Date: Sun, 06 Dec 2026 06:25:10 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: stevemeek82@gmail.com
Cc: manivannan.sadhasivam@oss.qualcomm.com, jeff.hugo@oss.qualcomm.com,
 mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261205232510.MxJpT%mhudan21@gmail.com>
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

A datapoint from another IPQ5018 board with a different Quectel modem,
because the signature you describe is the one I spent a while chasing.

The board is a whitelabel IPQ5018 CPE (QDM530) with a Quectel RG520N-EB
(SDX6x) on PCIe/MHI. It enumerates as the plain 17cb:0308, so it falls
through to the generic modem_qcom_v1 table rather than em1xx, and it runs
mhi_net + rmnet/QMAP on 6.18.60 (OpenWrt/ImmortalWrt), two Cortex-A53 at
1 GHz doing NAT, routing and Wi-Fi at the same time.

The failure reads the same as yours: under sustained downlink the rmnet
rx counter freezes mid-transfer while tx keeps rising, the link and the
registration stay up, the MHI state stays M0, nothing appears in the log,
and only a modem reset or a reboot brings the downlink back. It wedged
after 30-43k rmnet packets, a few tens of MB.

Where my evidence differs from yours is the doorbell. At the stall,
debugfs showed that the host's doorbell had been rung and did cover the
queued buffers: on IP_HW0(101) the write pointer was ~56 elements ahead
of the read pointer with db >= wp, while the dedicated DL event ring had
its read pointer caught up to its write pointer and the MSI for it had
gone silent. That does not match a cleared db_mode the device never asked
to leave - unless the doorbell I was looking at was written after the
device had already stopped. It is a single sample taken after the fact, so
I cannot time the two against each other, and I would not claim it rules
your mechanism out.

What fixed it here was ring depth: IP_HW0 UL/DL 128 -> 512 in
modem_qcom_v1, which Mani applied as cc3a63ee69b3. With doorbell burst
mode left enabled, that alone carried 648 MB of sustained downlink,
450,768 rmnet packets at ~2.0k packets/s, with rx_err, rx_drop and
rx_fifo all zero, where the unpatched driver wedged an order of magnitude
earlier.

I also ran your knob, since I had suspected the same thing you found:
burst mode disabled on the two hardware channels, on top of the 512-entry
ring, same load script. 648 MB and zero freeze as well - indistinguishable
from the ring change on its own. With the deeper ring I was never able to
reproduce the wedge with burst mode either on or off, so this board cannot
separate the two mechanisms. It only says the deeper ring was sufficient at
the rate I can reach.

That rate is the caveat. This cell gives me 25-35 Mbps, with QMAP
aggregating ~13 rmnet packets per MHI transfer. Your 16-stream, 135 Mbps
regime is well past anything I have measured, so if the lost handshake is
driven by how fast the ring drains, my runs would not have seen it.

If it would help decide whether the generic modem_qcom_v1 table wants
burst mode off as well, I am happy to run whatever you would like on this
board: burst on/off against a 128 or 512 ring in any combination, plus the
debugfs snapshot at the stall. The combination I never tried is the
interesting one - 128-entry ring with burst mode disabled - because that is
what would show whether turning burst mode off is enough on its own, or
whether the two are the same window seen from different sides.

Thanks,
Muhammad Huda Nugroho

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954242;
	b=47WvM1aw3KR5koRgCtXLFSbI5KHxPEoZ2/lVNFYM0PoBZYVV+gOkc1lY9tUvriQPPHq2
	 ytS+14uT1YCjVHNcUn4UH4uFVDRXDnwKB5YF1T8A8vzOn67kZdiQrgaS6sfD8R6Chz7yN
	 8Z4FrjFnxKXI6KvULrLtZVr+SIAoEhPYmCem19bTcoHpkZpQw4xBBf3r9uXBmBIhOpIRh
	 dWDLeIg+3HKyotQ8aBu0crmsWi7i0pR2MZBW8KkdlFxZ7zlZcYnjYv90zqng3o+l2/Rd2
	 XKvKSZyVraEnws4zGgHMCDIDa3MvEdElgrapfLtVA7Sl2l+tEx7d/+3h4MRu6XTXbVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
	b=JSdPvFbtD/Ru7j+tBBY6kcHgCAnSjUtvozcI3tn+cDb1lVUgjyVroVEDFOf6nUMNEFAg
	 MM8glZw2NlfB1p1Sob3Sp+OJQXWM/LF7cIBGalQ/c2To+TZhHz0alPucNDsPHGv/lv8vT
	 QtTdzunIuP27xS1IoVgf5zOpZ09zfEb/yk9fT18UmDmRZeiRpVtTWXt+kc3Aw97CemU8f
	 SFI76qVzK0PETZx8MMB89BjxyGR7KYsSqvR5LaLIaMLlA/0QX6COUvEnX11jrPQPLIknr
	 +56lrOfezZZWo6uSsY97AbolWifZwaE6e5QPjcOSftMe4ha5nPhCub4P809w+P2TBgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZXH8A2+;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C490606A31A
	for <mhi@lists.linux.dev>; Tue, 22 Dec 2026 15:44:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C490606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZXH8A2+
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so611175a91.3
        for <mhi@lists.linux.dev>; Tue, 22 Dec 2026 07:44:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797954241; x=1798559041; darn=lists.linux.dev;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
        b=gZXH8A2++DB1OmjR7AcXKveoiRFUS6xaPdHe7NyKHeg9lvyEOv2/P+AcXsoXVGufLq
         tH1d5IkJC46kYqYzuZ/nZp4sDLaA7LmLZuh+pzg5m1tk7Dj1CbHopK0AiXmpjL4DQ80z
         JBelKL/upsLHlgv6Y1a3L7gosLqsGO6UXZHLtLxUT0WQb+Re4IbPAJIimgZbAt0FZM56
         LAaokCv/v1pfcBU1Qwe3R2m72FCWkquToxvvpIGbPfAHsD96k1ffeABm/xT0qw3f45re
         k4ccMP3YOofigKabkFtHSXxfxCwz0U+bFit8vJcPmEOa4VEJtrTgZgLSnhv9HdQz2CB7
         J5Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954241; x=1798559041;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P091CQ1i/Agu/BuuEEyD9zWEd0t3xBSwZ2lxJ1kN9GM=;
        b=sEIR3Uss8bqT40cXSQjD4BRahcBj5oIezJHKEsy75pmbyorvQXOJ77H+gJ2hQy9Xop
         DwjRi+X2O0+0y7xLAWlBRdp1G/vmiE5s2OhAAegqH3SS1zGocz2pyXiqQnzh7Cihf5te
         rs9XRH5PdyuS5GBch8jQzbYXIZgcE4wyN9DUO75toUpYB5bXrnICD5thRBqtGfeNL7k3
         4DvcENPLFMQPltJbaSiv99EERG0NGO73s5iod/qzrLpoQjvc9FOkYhWSpZzfvO+K/QQl
         yXRCZISwrs42cR96q9cdjH62cTfc2zmqjXa8gbQOaE2xm1GIHCZ47dtLylKT6h6cV5Y2
         HrIw==
X-Forwarded-Encrypted: i=1; AL+hErEQeAuvieHuiFioyxR7uYsaW6sDzaFWd+FoTgUlvFlkhsFDvq4GTieEZ/6hxkiUbC2aSUc=@lists.linux.dev
X-Gm-Message-State: AB4q+uGeIRNIpvgkmi/Gqwq/IRu4V6HTBVUcJKOrQszS3oGnHTtQkUob
	WNnFzmIbhKuK7zupH3Pxm/rFAMZ4BfJsufiCbeKgGB4o3bY9I03At2KJ
X-Gm-Gg: AZFdTZeSRUYrkHZ0h2OCa+cpnlFt/+7cvLY5lwteG/vMFVRh7N5Q5B7nKBfEQs2wEpl
	6vVpgYQuVTaKUczpvHfzihOymkdoOlo6RGL8tXZ99dIM1laLdZPVRTyORgJrDp/7iNywos4aFZq
	v0uWlA4Hlei9+AInANYr3mVOsDgorRhsld9FpmI5jWD7RwxELkSGP7n60kMIxDQu4eEdMsM0s9Y
	dumbTcPcze6AH/SHlup72B+vmTzJDgVxe64llDV7eV4cfFIuceDKXr7jCvOokmKsSJYh9Ah0XyW
	p1vLc7KRhCrUdRhWrHaGd7H8iMuqBVVGMjNeIIifkU6dVqOTl8zidEHtlryijNJQui2BKLWNPFt
	lTVhU6TNmZVZfRjXjMvtvFUmfSkM8u7NMOfnguvu4EeZPqCPhnNR5Xh9aIuGxuNPQjbJzehwQe7
	Uy/ycfpcccv6QUgb/BLI27gC9CcTcwWcKIDnM15H9VME2ldrPiKRqcw7meRqrtKDKNGuDqarcxa
	/zmMijBjt+Zc6TJK6eRxSOp4qR6NsARkXuYXV9DtvMgg8vpGMjeHgz25eWcvDv8AZtCrlwfwrS1
	5yetbW5Nu34wqtAzoOvPDsiaXfxSTiF5krKaMvmQEwqEWY3ws8Ivk02QyFBl/WK1fyDJn5qgR8F
	ig3EAo1Rzd/4OQBApwBJJUVWqYtaT/hcw+XgYP5k=
X-Received: by 2002:a17:90b:2f4b:b0:3b5:a3:4424 with SMTP id 98e67ed59e1d1-3bbbb7c652fmr2659622a91.38.1797954241164;
        Tue, 22 Dec 2026 07:44:01 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1f6:3a00:967b:ab4f:b587:c7f9])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8696489b3a.52.2026.12.22.07.43.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:44:00 -0800 (PST)
Date: Tue, 22 Dec 2026 22:43:55 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261222154355.dE-Fo%mhudan21@gmail.com>
In-Reply-To: <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
 <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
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

Answering your question about October, and closing out the AT suggestion,
because this board turns out not to be able to run it.

On what changed. I can rule out two things and I have to admit one.

The kernel is not it: both periods ran 6.18 (6.18.44 and 6.18.54 behaved
identically back then, which is why I had already crossed the kernel off).
Receive steering is not it either, which is the one I had money on, since
the wedge-era runs and the recent ones differ there: rps_cpus=2 carried
2.7 GB and 1.5M packets clean, far past the old 30-43k-packet wedge point,
and rps_cpus=0 carried the rest.

The modem firmware is not it either, and I can say that with more
confidence than I expected to: ATI reported RG520NEBDFR03A04M4G on 10
October, AT+QGMR had reported the same build a month before that, and QMI
reports the same string today. So the same firmware was running on both
sides of the behaviour change, and both of the two things you suggested
might have moved - the kernel and the modem firmware - did not.

What did move is the userspace connection manager, including a send-path
fix for the kernel's qrtr_tx_wait blocking qsend. Before that fix the
manager could hang in sendto() on QRTR, and my notes from late October
record it doing exactly that on this board - though during a different
failure, one where the modem had dropped off PCIe entirely, so I cannot
claim it was also happening during the downlink wedges. If it was, part of
why they looked unrecoverable would have been the manager being stuck
rather than the modem, and "needed a modem reset" could have become "clears
itself" without the modem's behaviour changing at all. I offer that as the
leading candidate, not as something I have shown.

One correction before it misleads anyone, including me. I nearly reported
AT-over-DUN going mute as another thing that changed since October. It is
not: my own notes already had it measured at essentially 100% timeout on
2026-10-15, for exactly AT+QENG="servingcell" and AT+QCAINFO. It was
already broken then, so it is no evidence of a change.

On getting AT across a stall. I cannot, and the reasons are structural
rather than bad luck, so they are worth recording for anyone with this
hardware:

  - AT over the MHI DUN channel is dead, as above. Today it is worse than
    in October: the uplink TREs are not even consumed. At rest the channel
    shows rp pinned at base with ~13 queued transfers and db covering wp.
    The connection manager's own AT path times out identically, so it is
    not two readers fighting over the port.

  - The modem's own packet counters are structurally unavailable on this
    datapath. The hardware channels run rmnet/QMAP, and with IPA
    accelerating that path the WDS per-call counters stay at zero forever,
    so the manager falls back to the kernel netdev and labels the figures
    as such. A raw WDS Get Packet Statistics is refused outright with
    InvalidOperation. Whatever this board can tell me about downlink, it
    is telling me from the host side of MHI, which is the side your
    question is trying to look past.

  - adb into the modem is impossible while the modem is running. The
    IPQ5018 has a single combo PCIe/USB3 PHY shared between the pcie1
    controller and USB SuperSpeed, selected by a TCSR mux. This board's DT
    disables USB so the PHY stays with pcie1; enabling USB flips the mux
    and the modem never trains. So the one bus that would carry the
    modem's own AT and DIAG ports can only be brought up by taking the
    modem off PCIe first.

What I can still read over QMI is the serving-cell half of what you
suggested: band, EARFCN, PCI, TAC, bandwidth, timing advance, neighbours,
the carrier-aggregation layout and the data-service RAT. That covers
AT+QENG="servingcell" and AT+QCAINFO in substance, just not through AT.

I did try the one instrument that was left, DIAG over MHI, since it still
enumerates with USB disabled. It opens and then goes the same way as AT.

The host side is fine: open() returns at once, both DIAG channels go from
disabled to enabled with rings allocated, and the device acknowledges the
channel start, so the modem accepts the channel. But a DIAG request queued
on the uplink channel is never consumed - the write pointer advances by the
one descriptor, the doorbell covers it, and the read pointer stays at base
through more than ten seconds. Nothing comes back on the downlink channel
either, with fifteen buffers posted and its read pointer never moving.
Frame correctness is not the issue here: consumption happens in the MHI
transport before anything parses a DIAG frame, so an unconsumed descriptor
means the device-side client never read it at all.

That makes three channels with the same signature - DUN uplink, DIAG
uplink, and the hardware downlink channel at a stall. All enabled on both
sides, all with the host's descriptors queued and the doorbell rung, and
the device consuming none of them, while QMI over QRTR on its own channels
works perfectly throughout. My guess, and it is only that, is that the
modem's own userspace bridges the non-QMI pipes to its USB side rather than
to MHI - in October I found an AT bridge on the modem wired that way - so
with this board's USB host disabled there is nothing attached to the far
end of either pipe. Checking that needs a shell inside the modem, which
needs USB, which needs the modem off PCIe. It closes on itself.

You are right about M3, for the record: the endpoint here autosuspends two
seconds after the downlink goes quiet, so every probe I ran was on a device
that had already been through M3 and back.

The practical limit is quota. This board is a test unit rather than a
household router, on a personal SIM, and at four events per ~65 GB a stall
costs roughly 16 GB to catch. I am not going to buy that without a reason,
so unless the serving-cell data alone would tell you something I am
treating your thread as closed from my side. If it would, say so and I will
find the quota. Your patch stands on the D50's
evidence and mine stands on ring size matching Qualcomm's own driver;
neither is waiting on the other.

Thanks for the careful reading throughout. The self-recovery warning cost
me a day and your confirmation that the D50 never self-recovers is what
told me it was mine alone.

Thanks,
Muhammad Huda Nugroho

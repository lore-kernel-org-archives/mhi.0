Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247223;
	b=wYQiAzZaJcIZzx7bgnEK2dehNit6uXmxDhXKNed7Ru6arutwc1pJzLriZOXLa4adohN3
	 G5u3RWLZQv/NWeVt0JfUh0FRzG5+SY5CPOxCtuTO4FX0yBfjnX6CmTZGRd7ygW9B6qN29
	 4+z9dyJgDhYps8vOn44v7jVqqCePtYs6LllfAsi2BM69fjfAvlcIxx9SLMGSKnFsdellt
	 xjl+mi5QAQpJuN+7X/itsIR6EtDdaQ0KEnlvkjTWJPiYb8+955Ewf6EMIzPD8vXhfNbMG
	 4/Cb28mQ6aQwyj+McQwbB0b367R5ypdrvv93gMnoZxwRGmix7VW+otKI6NJH72stQzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
	b=dwhtMY3z4WApf6GuwJ2rYZWobCR4rY/Fcv4/KMG0kLoIvZ4vNeau+iXnsZM8eIwLiy2K
	 1dp9lqbIqZvrP/RDddZcYEYUvzQWu9NjilpthT03iodI+uGm5qPCo1DoKCcg/jKi/XR5q
	 ICz6xFbgM/EVRIWXeAs5o88cjePnjMYe2lf7xeRc5r0gHx1sYXfV5XUdEiYqPtWXFiccF
	 bTm5nCSlfmizvUA2dnxq6NSMkxAc+RQV146PIFdRxWlbCeesyeliLoE8nWudOxp6GzNQW
	 fhm53Gbc8mhjkx5wypXJjRmwFmjCwWMvZY9bBFBOFsVlTxzoe310eTUTGhP6pVnAtWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="d/WvJCvm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525AD606A6A2
	for <mhi@lists.linux.dev>; Mon, 14 Dec 2026 11:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525AD606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d/WvJCvm
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67be1e468a8so1906744d50.0
        for <mhi@lists.linux.dev>; Mon, 14 Dec 2026 03:20:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247222; cv=none;
        d=google.com; s=arc-20260327;
        b=smon8x4BXHuReq9N7t7hSMtBvFKfm5EAz1xmmkxS9Fo++JoqNsxxJYrkEr/4jC3asI
         db/9hf13FzK3X4A3OWs3eScW6bzC4MyJcNMxRpRklSR5K12aHvIQA7u11TS0cEK15Bu9
         s9EeLsqSUYjVV4Fc1G+iQsskNYF4usS5yiQPDMEJLnNzQbMP1NXX4cnBIjtDRGlfYswy
         4agZuTPjyvDg8R+VXJYLohO1yMXSLI0fhhSYsvCTXzucXNWNPv32v/Uu48VTHdUJqp1T
         qRT/EWYDaiwzI2vXSksOKkwOV7H5I6u5liRN3uqDLgQNgtOaRJARzt4G3xeyPQvabFq6
         XxFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        fh=ITm79i5vtSHuYcWQV2D8hpQy6gjQVN2udS2PDK2t+yM=;
        b=gmXXfPQ88hqKlam8fjrXxb2FKYXK+ht9U3XpytQph2joRRbk9CSCGlY5zyJwgDZW0p
         c474P4hvQZK4hEQ962cCWxUN2dgS3isXvZr+QB7RyfODIWwY8ZHXjuLXGJPJC356s59k
         W3o3Pg2KmefWmM34Xz3sKW3uQTam8S+ORwnK5xxbhw6H5N2yKLgeBY37kvgz7/+LHBip
         T15S491KGi6M9o5xQ48abX4hW1JLDqkGTYseo+oloIjs0H0NPWmIy9sis49BJ/yKqvk9
         PqmSIc5QSKpwD5o2eAMVNieD0QczxBlQYL58O/Rn/DuCW8mhSsWtNU8lC9h6gNJo7JHy
         jYzQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247222; x=1797852022; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        b=d/WvJCvmmL2rpp3pkU7yrT7cJQruLQTLCAGQP0M9PSpqWeeV7I69hxUD4dIpaz2sB3
         v5aD3F4SieANVXJ2EJxEnyhGaKSR0a5TTBXznfKbdgtymqlbnhrfxqL0f7wgSyNsdf33
         TX0zeEzApwkB9NlWweFFTlt1+hP7dXmsUaNkMbLgRvqNWvbKEdvg8fU5Y1BwLGMR0/+5
         qkct9nuaGw+eF/m7bPv4SMQHG7y09h7Xlx6wETDFKCif+Hug8Hfm3CYvRXK3+rQ/YhDL
         bUwry3CDPxvdXBXsrZGlgoD3zvLxmJUW0O6w72C2se0RQJOm+0j86dYXeooyMTN7KEBG
         VIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247222; x=1797852022;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zO1FKsVhj0JE2WWIJOPEqj4C0mj7aJmmyFUKB1fN97I=;
        b=U5rZ9qJ0CY5aq3AFgP5ivRarmnFAALJo4P64LMrdnzMbMFGTh+TI9ykmIN52/gIBMw
         yhdo1mkIJWrJluMAa7ZaC2aLFQRk3/rLmTXi28RQTdzyzDrzO74N1ZVMSNLzcibrokqw
         Y7cG2FlAfHPslhVzbzg9o7xf7K6TOPT9t4UFkA/eeNY32oIP34yXCwfxCpzA5VPp7uug
         /riAKAEdoSNyt1K8sa4DaAD3HNyUtLQPYxij26NOJyVz4JEuhwWH/nT4ycSvV3LtaEhE
         WExOt7MB9ONxYN1NQ0U1veGB3+UdgkUufDUYx2sO1uWKJd1d9+HuFrF4WaxYEv6ZlhNa
         zVFg==
X-Forwarded-Encrypted: i=1; AL+hErFDDK7q2XmVFpT59ufGIsH6t6CgaXGmUWv3W+Lo394YvVXoaWhRkmVbyDfd4RaqbgoYo0Y=@lists.linux.dev
X-Gm-Message-State: AB4q+uGiSdsKOFP3yQGhA2Ynn0mtug9rdUl8zK2nGiWbcL0Wtih9OIGZ
	OhrTyZs5a+LXdEg/DjAPZ4WwgePXUGYveJFtouPcnZ5I0x5UUwHhzq93c36N3bTB5zk7MrnTDIC
	H+0NMe8kdW/7xGKc8/udDOl+eHRgScvU=
X-Gm-Gg: AZFdTZe1W6ufPaPbFPswN/KU9uKRil12dVaoXs9H3EEa9vbJBgED/lNHtE9TLnxoFJc
	/+paYIYbGaXJR2URQ7LohWBvDXrsfKI5BHWVO+FU+0hrjdB2PxMYJCtIM2NBlubkwv1qccWTFzx
	nHHbC8ygWguNfN8pnW838PoPMIt6NjL1jEXmIaHKQBVGZvdAswlryH+aN3dGv1DLJW3ZdoUlsqx
	9m8H/syEQHBFx0Fshv6Lan3hqDoEI9IlNnhHymlP7G+4Sn/xRy7phWESAejk3JiD8KCXgd+UWMM
	ahPsDOBprbe6tCeDwRvRZPnQvnrYb3Iox8kH/oXuaHZ+ebKeYO1Fxq6EUt8657sSRfr0x/K1N0q
	1D13TMiLpWPXlADdgby5T59teuCvkhlRnlYtidbAR8TuD8d8jFfVTCUxi
X-Received: by 2002:a05:690e:4007:b0:67d:ba3f:a9a6 with SMTP id
 956f58d0204a3-680644a6098mr2764387d50.21.1797247222072; Mon, 14 Dec 2026
 03:20:22 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 03:20:21 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261213232210.DWr8d%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
 <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com> <20261213232210.DWr8d%mhudan21@gmail.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 03:20:21 -0800
X-Gm-Features: Aa3M54rmkVJ7jvyBTLpzsrQ_uCMgaiUaUjwOJ5Pa1ocwZI5kxhamJlPIWVoN2jQ
Message-ID: <CAPzME4a23_DunNmGJbsz_-jSsWXJ2J_9u-hLNUZENZUOMtqiSA@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
	Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

Thanks for running both of those, and for the self-recovery warning in
particular.

I think your board has a different failure from the D50's. Your captures
are the opposite of mine: db covers wp on both hardware channels, the DL
event ring is empty with its doorbell already at that value, and neither
doorbell restarts it. On the D50 the last doorbell on channel 101
covered a single buffer with db_mode cleared, and writing that doorbell
by hand brought the downlink back immediately, every time. Your device
has stopped on its own side. Mine had not.

On the coincidence window: the D50 never self-recovers, not once during
testing. Left alone it stayed dead until a reboot, through waits far
longer than 40s, and a manual doorbell brought it back in under a
second. There is no self-clearing window on this board for the write to
have landed in. Your point stands for anyone testing a board that
recovers on its own.

The thing I am most curious about yours is what changed between October
and now. A wedge that needed a modem reset after 30-43k packets and a
freeze that clears itself after about 40s do not sound like the same
bug. If the modem firmware or the kernel moved in between, the 512-entry
ring was measured against the October failure, and what you are catching
this week may have nothing to do with ring depth. Potentially worth
pinning down before anyone reads the ring change as a fix for these
captures.

Two differences between the boards that may matter. The D50 runs MBIM
over the two hardware channels rather than rmnet/QMAP, and I tested with
PCIe port PM disabled, which keeps any M3 cycle out of my picture
entirely. Your endpoint has been through M3 and back before any probe
runs. That mhi_pm_m0_transition() rings every event ring doorbell on
that resume and still does not restart your downlink fits everything
else in your captures: the device is simply not waiting on a doorbell.

Given that, I would stop looking at the host. Around 40s with nothing in
dmesg and nothing wrong in the rings, to me, suggests something on the
modem's own side recovering on a timer. If you can get AT access while
it is frozen, AT+QENG="servingcell" and AT+QCAINFO across a stall would
say whether it lines up with a reselection or an RLF recovery on the air
interface, and the modem's own packet counters would say whether the
device still thinks it is receiving. If it is counting downlinks that
never reach the host, the fault occurs between the modem's data path and
MHI rather than in either.

I would agree on the soak. Four events per 65 GB would not settle
anything either way. On the evidence available, I would not push burst
mode off into modem_qcom_v1. Whatever is stalling your board is not the
lost doorbell handshake, therefore turning burst mode off there would be
a change with no mechanism behind it.

Thanks,
Steve

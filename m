Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796558813;
	b=IMxuCfsFKhs2jh4WoMRB3DDIlNgM+1bDZcpo+1sUZBmE37vj+CA7aMZT6aWQBBee+jUA
	 8/rysjpo+Rc2bTHUCGJqqR1DCaXerR8SGOyg4odWp9C6hyOKv3upkz/lJ6qNRTNw99pL+
	 d1j4nlt/Wp+ot0t/+mSw1HbpMkHOaSlFBufhHZD8ejVMiwF0yHafR2v+IjF2OzFHpuNzW
	 rO6157EXRGSZIQ0K7OVctLSDjvvd/Shn3qn5KB2Y3V8XuGkcvOsSb2Maqab54Dhj0peT/
	 LewvS4tfY6ovYHGuzX5C88hYFlZXk1ML6kITQRUTQTBdQMbDw79bmMPVh6qwm3xVkbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
	b=rE02MWRBwH+Ensoiq5POCELFfeW5fv5bT9DMv07wl51inAHV1Usfx/KShtzNTpTcbUFZ
	 K8azi94QW355/I8V1WdvWr4tCPNW96xFYezA7ZPwxDwPzrXLpF3oWFBcW/X7u4OkptgOZ
	 aeNIU7s99nrjPtI5A8PvQRw78cO1yz5EHic3uUFT4bG70zyjouZIiEnZbTybKc+aNaxr7
	 Doq+7yFQigJiVuFE/OmZF+m2rAZ1nOzZNxoXQBKlK7/yEix55ymfx2B1oxx/AwngmxOdX
	 fyFK/PRX820W3w5sECqY+sKA7kObJ6+tiYx8b8r5o/gCjz6HD+dPLC+prPBOhP4YqHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uApLYz2E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9685A606A322
	for <mhi@lists.linux.dev>; Sun,  6 Dec 2026 12:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9685A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uApLYz2E
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso2234069d50.1
        for <mhi@lists.linux.dev>; Sun, 06 Dec 2026 04:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796558812; cv=none;
        d=google.com; s=arc-20260327;
        b=rbNCsw2Jq3gVbL6Qoa9x7YBE6cmCdDvi/RwgB9OnBOmkuylThiFOTUaPSsJLcEJRmY
         5H84l0+Kcqov095zYgYR/rPUAXm+2XO2nMx4U7UaU6Hl/A9ylqETsgyYhKUSvuHGurL9
         1cpfnDN/Zl0u2BHvn3nxGpEiZhZcTwP0hNeiYfKeRwE/991ZcN/z4nSueu0rsicEtAbJ
         o30poBTY7uqFKfD772s6G/qTeHxunUibzoIojN52EtdOSloeeFuiAi8DpSZ/+LCFhagf
         lxIihh/bYosbJj1Up42VTsd/bD4PzkE6RUvPvMnchqoMegYiBtt4VIXpBpYs8SYOagw1
         yq/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
        fh=YFR2yZszAZCr1k912/oLEh5B1auBoGjDhVHkfMKJRWM=;
        b=C2LeWGrptrA5P+x2EvxijmwvUdM8DsY+sXYZokN9kt0uan2cLiUXkNM/QaMmxySrAi
         ZM5It6xLLfNYGc6BiQRcrfjwo5o8PvV+guVJTCA8DKa1XufMGxd9TnXgtYeWS1yDHr5G
         KIXuoWLmDHOZ04p0Ibw4O2I8yMKYB4oLZ0KrrQX2o6Vjh4k2/hlKj0sc9NeyI8/gIf3P
         YQEoDT8cUVDr4bI3IMGEhvi38Np2VmUylqcJPs6Not3UnP9gCaV8xo/aklt/VeHbewnF
         cUgEW3U/k5nSh891bT7eD9Rn1wl5AP46EnKaAuoo0hz4UqfiN8SyoLktrJYuZpKBfId1
         mdgA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558812; x=1797163612; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
        b=uApLYz2E6jPSeJoD+dNidOxzBoSdhMTYPIkkDKxapCuUpXYbV7e/VhiDdYRVDXaclp
         stuAWthQ5nSF26Zxqwoj7yIcz9Bhn9CkTJr0uy1Q5Wq5FTUyLhFc+dKX0iBcCbPYWBwU
         HGHxjePeeWpjhWef3FJhRnpnWV5Ilw3FKTZfWxOQeC2CSC2QNSmPzQBfswuXLwV2bV5l
         eVrNjaw8sv56BNhnmvTkXPwUy037FBlBvPgkikKt3yhW3GhlrJ1yQ6hiAUnf3sJnUwmh
         +SOnwQOD8DOtd/4EBEJmCnt/4PQnX5DYriaoqpDHjkKGChY7kkS3MM+wPUAyVdUjdR+b
         R6BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558812; x=1797163612;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aKcYDtE5rs+TaCF6P6vF2h1y4VQO812WK+p2mYmHfNM=;
        b=yEdymc79KyxD/KVXhfwd8kF7O6YGX3ST2HYCXTYTYUW5M0WnL3Svei3RldgtA9iLwJ
         b7qXqhmeaZuo8Nhdlr2An8fDOND9s8tA1wj7uBa1amGP0DZnhjqqrTuHjec9xCwY2hgZ
         beTJF8YkIh4sVcgS8kB7FTa33OrhoEI5NNGc5z0hVVOdgLx1Cf4z/qTjv52w/dkD0/8w
         EETS9Mre4f8MlfXlPtOhwLK6v+vrrlisMyQOZbp8gZcChgC5EMsY6nb4v2mjZhnu0JoH
         Kz3oUjx2scgMnPKgSbDp40RHQbRA0CDI5eX/VSsdleWvR+p5uNYX4cw1CG/RKkp/hO5B
         +Cjw==
X-Forwarded-Encrypted: i=1; AL+hErFAGQqVa5hyXvd5LBLHdTGg2gzp9+jXMKXWAZ31q6aD3lLLHdJZe1HweehEVv2zjljqzSs=@lists.linux.dev
X-Gm-Message-State: AB4q+uGY7LVMCxSZ9PSQ5sIq7N9kAE+clSVbJgsGfCzNYDnZkpFgXfZJ
	/gkG5Pq+E8HdTtqC1+VxnQ7J3aaTDoIVND+IyyRfIyWKM2D7m36lSQJZJdo3rnNCKTFx826fpoK
	EcHYpY8lGsIFpTzzP6v5E2c1ffmLrfuTjWQ==
X-Gm-Gg: AZFdTZejLIfISwfidc+p1RJVUrG9L8/scPAYHl4u+Eg1Md94YJ1BKNV+yBM1GOW0JlO
	LiruZRtAQn27PSBlRXEcFdn6lC2fe+bLZ7I5LDKZmqtiY95EMDn7DVz0gt6w6QifcJxH69yHAfa
	x++g5Hvn2dWL+0vc2LSLHrfyjQQUE82PzxqGJGa99EpmbyyVfocKMTGTBtAWfMBVc6T089mEMtG
	pLXSNDwDLwiXvQewoJfwUz0Up7KXEDgfTV8FdjYU4wgIMlhTcOWSVy9fF7g619rSMALsNkGf7iU
	WmzHoLOPvIrZkF0FClJnLVa4gqz4hE1DruM85JeT1bc/O47r58HiIO3Z1z5zXmWem8829gtYHVu
	BZigzHvqVtukypPvhm08t5+fVOP5VxBfvsfIp
X-Received: by 2002:a05:690e:128e:b0:677:d419:3a54 with SMTP id
 956f58d0204a3-67f6ec4c6f1mr3843517d50.28.1796558812486; Sun, 06 Dec 2026
 04:06:52 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 04:06:52 -0800
From: Steve Meek <stevemeek82@gmail.com>
In-Reply-To: <20261205232510.MxJpT%mhudan21@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com> <20261205232510.MxJpT%mhudan21@gmail.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 6 Dec 2026 04:06:52 -0800
X-Gm-Features: Aa3M54qjirUvF0ykJPfUlXy9dHr3bEoeby3e1VqxGAmJhgeiU5GOtQYYstr9jjs
Message-ID: <CAPzME4Zj56cuGER2qzN=qaP7x1swVX9NaCBVLUD=YVBUZj3ExA@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, manivannan.sadhasivam@oss.qualcomm.com, 
	jeff.hugo@oss.qualcomm.com, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

Thanks for the data, that's really useful. Mani applied this one on
2 Dec.

The combination you didn't try is actually what I've been running: the
RM500Q-AE keeps the 128-entry ring and only has burst mode off. That ran
about 200 seconds of multi-stream downloads at up to 135 Mbps with no
stall, where it stalled in the first 25 seconds with burst on. So on
this modem burst off alone was enough, at a rate well above what your
cell gives you. It's a different modem and a different channel table
though, so I wouldn't read too much into it for modem_qcom_v1.

I didn't try the 512 ring on the RM500Q-AE, so I can't say if that would
have fixed it on its own as well.

Thanks,
Steve

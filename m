Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559552;
	b=QrYFgkPZnZ2C+MgIwLc2OntVgndBze9a4mtTae/Vbx/79RVeqJrRyNrgINFrMi+RXoPS
	 2u6RURPfY8KeKONuCc5f+t6rmvGLSuK+ZwnUabuqb58p4aSxtt1iNakwqotNUsJeE5JXm
	 7yZzYPH7D7+EON9IJU9nEFTvNYvz264pLYq8iVwTkohTdTC2+ReV+2gGynSoec1xRkbYs
	 F4E4bwTIQB2x3g8Y2hQg6KSH/M3QnaKEJLkhHHIDW0Dar0ae9h4cRa1GBRdXsiG6Gq1Rh
	 2tNt3cBVCBPCYAc1JgZCyulAHjLDO0VcMPdfkCAVI9VWyzgJJASlcXuOpMU7d9rWVEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
	b=ciHU+LIExnO0GgoloL6q+/XcZf1qFinmXT2hKUiKHzqr1q5QYyq1AGgXcqDt5KBQNnTb
	 woJ+YQbasty6L5G+G+kZpMHn5dU3HcfidkV+chH22PXNVHAkA2OKfLSvsCn7BwqSNvvFj
	 1iTfVveMt+kGJzRrtwSoEtvLhaLj77U37xuzcU/6YIKrH+I4f0zZ2PwuhfvZqOOI5wO+c
	 Po9ShHSPmzuGg1BVULaY8RgRXMSy5KdNiRIGHUZui2xX4H4mZw0MVE01RctTFj9IFyZk3
	 v6XUIA7Glp/yvRzhXrDMnfz2CeMGAG9ryddv5whuZpJjqepS0xlQzfWhR0u06g2JUWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHuSoOYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026A8606A322
	for <mhi@lists.linux.dev>; Sun,  6 Dec 2026 12:19:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026A8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHuSoOYp
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-679aeeddc6bso2133717d50.2
        for <mhi@lists.linux.dev>; Sun, 06 Dec 2026 04:19:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559551; cv=none;
        d=google.com; s=arc-20260327;
        b=MCI5X67hEUICqn5q+IRx5GX5HDotVQ//mo19NZsba7l4ILfi9XqmOrFhSkz3wX+Hbx
         tPKdbTgnCet2TZNffaijQfMDpos5+Kk5lQtXaFiMAWVFS6G0PYUq70gdoMlQCk8HyLJO
         y0+i9VdUR2nhiEMQP9pO+/UpDp55WLtBva+376dj6TY1qSMSftyEsLOaFlEk9i84+2J1
         vhrtHxRq+D7xKXKs8eJWWYTIWTaFNf1Y+LUMwl+eyY+0terbTgh1EP9h47PrKJx0wIb9
         hO53QLEbzomLKNd2gTu2MQiSpF95IwOBAuHmOmD22MOmm5fyeNzIaVu7tB/C48zUgh2Y
         VfiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        fh=ZzN59l5yFrUZY2VVGsmmxjhZ8IMce5QGUDUZvrs5k5Y=;
        b=VqNsNB/zb3tLiNbvRm71SekD18ZfRZ92Z2izfl4cKzHUthiV/ljL0bVZFUgoqoE8hl
         CpgkYgYlUgKfZeyPkwCl+XS0w+VTcTfzEBeao7zSoZLUIXr3Jq+CBTe/QLZLYSllQWYD
         rvTdE6RSVFt3rLZhBuhPCKAOH3MX9SWNDou5KR0tdJlBEAkEf+sjuZjDJt+w1vrrtBsL
         PYuPzZeTNr7m4Idb0pol8G4Y7znFU09xgdpiOt9eDj4mqsNrqX7OBShYWnBvlZ+QI0wg
         Z0ueolclrEjxmTBo+bv8m0B+LU4sQUAaDkXxb8Fr5gK3iikDcnRMPVw2TavTaotaJi/7
         oLqQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559551; x=1797164351; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        b=cHuSoOYpf8+0VWlv9kMF0vhoYtH5+l8H6ACj4nT+nX/ibaTKNrOaxH7PnIJWU6LE04
         Tb6CiRvZ5W/3Ogorz3KqpkTGmVv1a7Na6DplsKBbSjQji1MjrZoh8i25MfxjGgefaHqH
         5/gPwA7H8rjpKbs0IAMHuv1aJQ7Al41deKTfkl4Y8Q3MSzYxYUEN6CvGHst0p7014Xgl
         K5TD881shRQ5ylp92jiAtyhgMp5UIN1wjwaG2Nc3j8k82I7P9s/8XEQTCnDzJ4VYmi0D
         8ozy/D4qCYn9Cw6FqL8lu8YA9oiTaIb350BgisuX5/zzNb2mEwQxdhsPmMIg7i4iBd0b
         gSig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559551; x=1797164351;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTrM0mLsFBQMknQjlj8leHHNhNW+gCS8sp3AE3hSZMU=;
        b=bDAJnTnYkjnIJMBa9F3tXfv/9J5TkVG+k+Bc9cYAMNmfCFU+mz3IicIHuXAkc6u3Aj
         pI1dPQigFNZu1+xFD3dJzybuoodTAuedYmaptZtcJCycABmBlWi2qETb+3jCbhUoGFeI
         E+llduWVMUovPrODlOe7vheiTvonBZvzOCWEU3qil43FNh1Pa4FkvmMmBIIKWsz3eO92
         nNs7rt0RH4B3z7AxFd3RaNRqFwFAxDEaB3WUrwKHiGvewqkythdVnvZEWYvJgfFUJDaG
         cdPOn5n8qBKZFwWrsdxCRVQIMo3Uiy7Nsr9yXohL+H/z5J73JQBooLpIEFHuK7RqNKlz
         qyUQ==
X-Forwarded-Encrypted: i=1; AL+hErEzE8teC6+zjyZbK9VmK6vSL8n88QyZt0TaEbQnSeld4g19cGmy18y4r8sflDG3OLNBx2E=@lists.linux.dev
X-Gm-Message-State: AB4q+uFbO1wKSGoiFTJT5dNS3nEydX602S+5Dyq/3ZsH5HaELDv07Qdu
	z9X3Qo7O8WSOAdCtX2XjR56VJjixFnmdh1gvvpDJBlof2CkN7sNbgWRZA5pcWH5wyqEBoRZzSsK
	1f2dOrQ/R4RFpT9y7bgCnnmq27tEuRe0=
X-Gm-Gg: AZFdTZc7BrbuAsZj0YeykoeUdikHwS6ulZeUXgcyZER1cQ08KAIYjcpkEpdN7HCb4ws
	/kEfBFe4PJ/u0x02O6GHAVrkrjSoTleaWXATPaGkN32vCQNmjK4kDbi+FZa8EmTUe+3I7oAkEuI
	YeYBpDMCjQmBmIkMRuXEw8K9f1lB+HGPHStMFd4W59dBTfq+j9pXVdce+iq+199UpYO18El343R
	aUXzP7lzjNIJjOYg9wr5jkKZijNjc+Gy19LRdksYJhTveoOIVmIqvp/W1pC0U2LBDS3U3c879eW
	RJZXaLVrDEWeNodAWpISsJshHbjfFd1d11OVTD02UPFKXo2E7MxzxPgLA3vRR2KylOfmWBBWQW+
	A/Wt/y4ZCUZQLpW3N+jA6a6DYomuLGTGRuwz3
X-Received: by 2002:a05:690e:484e:b0:67b:fc8a:51b4 with SMTP id
 956f58d0204a3-67f7245fba1mr1829793d50.81.1796559551103; Sun, 06 Dec 2026
 04:19:11 -0800 (PST)
Received: from 16659893159 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 04:19:10 -0800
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
Date: Sun, 6 Dec 2026 04:19:10 -0800
X-Gm-Features: Aa3M54oQ4g7rLfd56bPunlkiwXQ9nb6OgNkOYLy5Pk-qwJhrcErcz3_PqzMqq5I
Message-ID: <CAPzME4Y5KbFzJa4283VUTUHfykc1EgcUSVU4zA2G-WKfERxu3Q@mail.gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst mode
 for Quectel RM500Q-AE
To: Muhammad Huda Nugroho <mhudan21@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, manivannan.sadhasivam@oss.qualcomm.com, 
	jeff.hugo@oss.qualcomm.com, mhi@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Muhammad,

If you're up for running it, the test that proved it on the D50 was
ringing the doorbell by hand at the stall, without resetting anything.
If the downlink comes straight back, the device missed or ignored a
doorbell. If it doesn't, the device has stopped on its own side, which
would fit what your debugfs showed.

What I did, on a 128-entry ring build so it actually stalls:

1. Read CHDBOFF from BAR0 + 0x18. On the RM500Q-AE it was 0x300, so
   channel 101's doorbell is CHDBOFF + 8 * 101 = 0x628.
2. At the stall, take the channel 101 context wp from
   /sys/kernel/debug/mhi/<dev>/channels (the bus address, not the local
   pointer).
3. Write 0 to the high word (doorbell + 4) first, then the wp to the
   doorbell. I used a small mmio tool on resource0 of the modem's PCI
   device.

On the D50 the downlink came back immediately every time.

If that doesn't bring yours back, it might be worth doing the same for
the downlink event ring: ERDBOFF from BAR0 + 0x20, the ring's doorbell
at ERDBOFF + 8 * ring number, written with the event ring wp from the
events file. If that's what brings it back, the device had run out of
room to post completions rather than missing a channel doorbell.

And the 128-entry ring with burst mode off would still be good to run.
If that never stalls either, it points to modem_qcom_v1 wanting the
same change.

Thanks,
Steve

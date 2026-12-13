Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204180;
	b=MqHmcwx+aPyBk5tHJnTMbFpa7hcMggLBGpfiyTz1T5SP87vCWFBlnNQ0D/mPEtvlviUi
	 wJ9qFEIu3tScRjgS5Vh4asi4n4VokPAmaMXk9+NMYiUfQGVURKprd4LY8KtO+/GhYp7Bx
	 P9eM6tg44sn4t1foHMYxBEplUYAsDbqAKKQkJ0C2sz9jICIluP6e4M5zTx2+HZ2wYFjFJ
	 CLA8yfsm9JwXHCk6fqKVO30zlkGFWvR8EjVv9mvQ6tGMUZTmwxEJvlWvWQ7y1R7AuFGgv
	 Za+ELmOehATUEYlV8MO0OwUv7bHyaeWZzhzHmnxzxq6vvjKvJMGsfBjNrbgoM/UxGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
	b=B+slc7cBj24oVVj4zhAULrahPExlcuTK9Zi4tWVjxpbMblCtmBF2XYLFulCnIL18wQRp
	 MggSDHmlJ5SDALoPSpDmqzCf2iRsWXfZLKoX7WS6d6bPqhfmZKu1iOtL9YBiaWbiyRkGl
	 gWfQRjoCvac6pFnJXkFzpLIv9tuOIqQZLbuvUvkOrbghrybVJeORBepYZv1OWJjDH4kkM
	 fPc4adESrks2FxYvT7qX1J+T59oNiQlUlJAW4xwMTfNQqCd97WpSdjBjZ1E/3mypupv/t
	 qOORnuifAM04tE7k3o+KLMHHpjb0FjSJ1GWxWXwJ1LKYsm+6GtLJknMvJ0V0u2kK1yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEa4OqVD;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F47D606A329
	for <mhi@lists.linux.dev>; Sun, 13 Dec 2026 23:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F47D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dEa4OqVD
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so2893364a91.1
        for <mhi@lists.linux.dev>; Sun, 13 Dec 2026 15:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797204180; x=1797808980; darn=lists.linux.dev;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
        b=dEa4OqVDHI/VyIxL0Wkl4hP5Fi5k6hHiUU0f2lGrdT5q6cHLRFS/pOaQ5QauNFJ8Dr
         Ear37xPep6U7Fcov4PcJg29bydHYZJUiC0H/DoyDB1WlncYG1cMljFU4Xw96L9BsC8Su
         UmSahceOKK8b7QH1kYdFvQBgceJVmiEeCe+sCszlEg/aYJ6KAUqj7kqf0c5HoSnMvSxQ
         IzgNpEAW61NX7u87xDdc7/tqpfzgQDAC5rtr1905y0thlZ2fBm6BgBZij4yk7CzQpa+s
         2k1t1xZTPVlvjGDBHu8Mol58gqkulHVuKoWvjc57ELyhuvNCkrpBXa3gGhlXWbUGOJhA
         bQUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797204180; x=1797808980;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vqxPmp9MBroOuk4eqFAQMM8NJ4M4pXVNa0Xbw21YDJM=;
        b=e7UxQQiVBMwkHFVPKkiHlFsgTXFvLZGHXvoQURshOBYLOqR7ivc+RkU0QMsyxPc1Fl
         aelfuDX5B6SKYD0YAoub0x0KrZXaDKiAFSqD/NJsdrIrwNYeO6yh77oIA73LhkHvSOtg
         AOl6mHbe3V7w7PQNHfUI0Ot3XeVetIFutt2z9pRLBl6xJLWxJMpmiwDufLyGZaMvOrvK
         3B1j8GuAsscxNEZD1DUrlU4ZWGvpVkXkNFGa3JeweVdngNXVXGnzItL7O9ZCWC1xP716
         WjVX215OiSRQ1AimuGophLl0IErs6Jm5nOoytBxcILAntbaE8BCZ46TEAqqXBSol0VPC
         5WJQ==
X-Forwarded-Encrypted: i=1; AL+hErGI5oR8myeZwh2K/vU6VVNUqBSpYowaic2mY1D7CmJUKBgRqAntrIhj7FelOYHcyzBhZaY=@lists.linux.dev
X-Gm-Message-State: AB4q+uGbygm4fTh9WKDHwVpMDyIwXxuMkcuukD5hEecCR0MrF/GO18Bf
	1KmnXRjTOaf1S5H2yXYDH7xPC88y25FWaQJyNhQhuHBCnnkwMEm+bsoN
X-Gm-Gg: AZFdTZfbjubC4TBlQyvvGaPbZh82krnOtgUjr707U6aaB/3ITCXiWEUy8OIjySkOx/g
	5w8z+dH0zhycEre7/kG2a0ZOxCjDEHpfXXiaLH0yY6OYESI7TusxU/6FTTDdKxsVRTZrx9OV7pI
	i82MfXVeAqqLw8o/yPqnZ4q2jYEf1EJldswDevEazqpqRhoZ3RuWM3uHDGu7ZvP67MOXM0msIgH
	8ZpW0fypuegGfcDr71RDtN9ENiHV8sWVCRaiOkPeLSh8jWcewUzFGZQ+r1Po+p/eiUElI+0gnwy
	lyPo/ECpi2jO/hUOfGwgQyVeGNVKjlgj/rHgk9km/JM5EzKLSjlZPBafnAepCxj9+S2M6DDDP15
	H18CyYiLHGFeuAzFSLW6nqbls3qo1/cazSFYKKiJH9hdyn4KYNmRrLOlvb6smoU1csbRlcNplY8
	tUCQNfCLojvuaNEFXJao7QXOgjYmdsp5N5fV4rET/2GebiSDLwCoeh526nudnDSF+EjntktsRA3
	/GwvBM5CMzx8IpUhiJeJ9fOoEs+EXPWeLtnxu5TLh81y8sZ2fkzmmZt6JSFkzDrJnUP/ElTsVcy
	kLz3eEPrBVbJk55Bu26EP5c1GltItnLT0nNzmM7tTEdDbC+8HFG2v8tMoJlJNy7IRNguo1Aqzhg
	DJailEXwkL4FLIo0rLd1OCRRnD1FKy4A/y7u3UkfK
X-Received: by 2002:a17:90b:4ace:b0:3b3:b636:5643 with SMTP id 98e67ed59e1d1-3b8dcda692dmr3260853a91.8.1797204179649;
        Sun, 13 Dec 2026 15:22:59 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:158:7bfb:5e53:be36:4fe4:d14d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea457508f3sm1908038b3a.56.2026.12.13.15.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 15:22:59 -0800 (PST)
Date: Mon, 14 Dec 2026 06:22:54 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Enlarge the generic
 Qualcomm IP_HW0 rings to 512
Message-ID: <20261213232254.lW0-w%mhudan21@gmail.com>
In-Reply-To: <20261129175239.Kyoce%mhudan21@gmail.com>
References: <20261129175239.Kyoce%mhudan21@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list

Hi Mani, Greg,

A correction to the evidence behind this patch, while it is still in
char-misc-next and before it reaches a release. Nothing here is false,
but the causal claim in the commit message is weaker than it reads, and
I would rather say so myself.

The message says the 128-descriptor IP_HW0 ring "wedged after 30-43k
packets, a few tens of MB", and "nothing short of a modem reset recovers
it".

Over the last two days I ran the unpatched 128-descriptor configuration
on the same board again, deliberately, to answer a separate question on
Steve Meek's RM500Q-AE burst-mode thread. It no longer behaves that way.
Roughly 65 GB of sustained single-stream downlink produced four downlink
freezes, every one of which cleared on its own in about 40 s. No hard
wedge, and no modem reset was needed at any point. The old wedge used to
appear within a few tens of MB; individual clean runs now reach 6.3 GB
and 4.5M packets with no freeze at all.

I also checked the obvious host-side variable. Receive steering was the
main suspect, since the wedge-era runs and the recent ones differ there.
It does not account for it: rps_cpus=2 ran 2.7 GB and 1.5M packets
clean, far past the old 30-43k-packet wedge point, and rps_cpus=0 ran
the rest. Both settings now survive well beyond where it used to fail.

So something about this board or the network changed between October and
now, and I have not identified it. What that means for the patch is that
the before/after comparison spans more than this one-line change, and
the "it wedged, then it did not" reading is not as isolated as my
wording suggests.

I am not asking for a revert, and I do not think the change is wrong.
512 is what Qualcomm's own out-of-tree pcie_mhi driver uses, two
profiles in the same file already use it for channels 100 and 101, and
the cost is ~27 KiB per channel. The deeper ring is defensible on those
grounds alone. But if you would rather amend the message, drop the
causal sentences, or hold it, that is your call and I will not be put
out by it.

For completeness, on the separate question: the stall this board still
shows is not the db_mode wedge Steve found. At the freeze, db covers wp
on both hardware channels, the DL event ring is empty with its doorbell
already holding that value, and neither the channel nor the event-ring
doorbell written by hand restarts the downlink. Details are in my reply
on that thread.

Thanks,
Muhammad Huda Nugroho

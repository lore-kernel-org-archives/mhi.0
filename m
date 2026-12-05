Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513567;
	b=bcMhHzB0aEPR/EQ/ohiLLrUWnA3Ncr7oLcnOREBtjIFuE47KuATc8UpVnH/1PglPizcE
	 WcnVtBFML2hlxY2KfkO6zHpDi/qzFjgg3C7T8NsuhzBkUxpxYu+efzF8www5x9Ago/mAD
	 FOV/SmtunrVfRNidwE63PgPIBKlV68E1U7Im9WIgoD07Tkx9cFdzg6Eue10/qOCFBUiYG
	 97fLUTmK1lUOkk6W5dbYsQCO4M1FfN5ZMqAZcOtcCKe/Zuw2hWSAHwdu0HyHxCe/9vI/f
	 W2QVlfwCiDAinndjXMYfmlQjfoAxWcqdKY9dxxOmmrEAQjJKfhbJuSotzdB4wJMlh7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:User-Agent;
	bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
	b=bPpgWtY8N7BYrDayG79LCC/Vs2KRyFkKm+HlvSXDrmb6z2PrZ7u61t4dTHIw8yb+A/MS
	 6AKFLzEX3a1DFMS9Zn17RWbBQ7BQg+pRIWU3+V1nYpN+QvxjIiR/xqFvDTRYzOtCA3FXQ
	 SyPpEzrH4VGyzgKNG0RgRMFX94amBero+GiU7zWGwv8Xu2Mua6rQLp+h1yp/HOSEjehk0
	 rAs/z9eT1jVW6Y4vc1NfzWYCv4zx+VECHfOpzwb5E/3J6+1/wxE3MC6inlBe8xM5Mhq+H
	 ggePKXrGEMNWhd5RB69OMeEeJ2YMyO3Qv3tFeJTs6O8VSAZr3Z2qzkl0GsiEBd5u8nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9SLxmd7;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3133B606A32F
	for <mhi@lists.linux.dev>; Sat,  5 Dec 2026 23:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3133B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W9SLxmd7
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so1488308a91.1
        for <mhi@lists.linux.dev>; Sat, 05 Dec 2026 15:32:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513566; x=1797118366; darn=lists.linux.dev;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
        b=W9SLxmd7pF4+iYiGqHbiBtka9Dqxmy6LSMlWvCUrhsd9aezUjAMOvdWOX4u/J5Cssq
         FlwqMFOkBU6x7HN5r3quKyKewKVoMpuu9Stm2f0EW+8hL9My//roWCFScbdUIVdW7Cwk
         aQD/Jx1kLbjWVQ/ymTWSZ8rLd6IXyTMNgvWfobRDPNMhPzNbQIb1hvE/kwSw8DX9GoWq
         7rveuHCZej/0YB4YkAFafHOLNGnnIltPbozU5vLFshji1tGqD1PuOcPatwxFoA3Ox8b4
         rAJFOppDcR14Be9vj2c7xx20es3XUlDBkBBbsfNYn5/EToyGNXfXLTu4KFzDvYAXLTOy
         F2XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513566; x=1797118366;
        h=user-agent:references:in-reply-to:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CvP0iPN7rDcOOKP954kyoU09rGgalw+Qi4KZZoxmxiA=;
        b=za1OkwN0DzZQDibj3ITFTGtdbXECd3OJAP3xlqhX+XJ9ypads5m7A9jJNH3wOguDAQ
         4zW7uCgO9cjU0P6WDISd7aancSQSZ9uiX3Vg1XkMoPe9/z9/by425ZeD9MQ6UaabolAY
         UFnW+N1UgjjiHuJeDBLl+BSXTpstIJgl78z0sLDlqXMveVUS+LL06wfizsRCFZETwVkX
         FlY1PpNvTsgBi/EtldYATIaEKrDOhq5yySN+6xvc4Wzh8JDg/but+2krn/kVL/qXRqKR
         tQXqnDYW06mjav3E6b3GgMMcvu/vDy4f7BwKVjpnVsZwuEfts1AifavYkttjdItt67po
         rvlw==
X-Forwarded-Encrypted: i=1; AL+hErEwwighYR3AYB+3kRjNxGS3DiNMLJqcQxgldO9ytAbu7tVMGDWagtxxf1P/xupsBaNQrSY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHtnIKqoL19t/sjCyXgmz20MqaXQcFembsNb1/zyqq9MQ+7YSQf
	P4+5kBERYdATD7xWwbesnzsitibHlzG9zEwkvNvKbelZ5piU/RcMz9pB
X-Gm-Gg: AZFdTZeP0KXudicvjY1hFztrzRg9Fo6xYJW2v/DNNFoMdrADKuF+2fA4vKalTuFfqRx
	SzXAa7oQEDKoTS3fCfk3R3iErnBaWpSzJHJRZmcEQu7naxth32pq2PHGlaQyJWDeji+b/KyRVxM
	/EECmrgUNCqC+5KbuqdgcCkAwZCDiT9or8feeaGmCjfuCLeArj+cIVfW7IDvHzffWpfU8NWiZVN
	Gbg0ZjUyPVRCqlwfIKW9BD6+c+s91Hl5k3h3tOr21yMcNo+6ymahg89UZCswtU5SoGz/JA+zL1+
	qOlG9Fw2uY9a5iKJawBPiugxS7cHxPE3umR+kQk9nZADvCX0DtgFIT167FzRYH2/KRkG4ar+Zgw
	W3x42jOeTjhL93msIlGwvq79Ufsb2lxY4Z/Nx7/V6aFFwvKCmzEJLrT+ZBkFjHLO4Pdhkyc7EGw
	D7dBPsN+pM+Mmhlt7ZIECoVglY0ux48wHBqHLA5/2LRIgVr0bBhh+56Pf+wTAxQo1x+1fNCx7+B
	pz0WSWbpwoNNHP8brE5n6BDhSgt8qsUzqe0xH4uwMhgpWAAZiEoVtSq/700tJZcrGx3N33cucob
	NDlv2/LeQbg98lXIVC7jrXcsuF/HC0AQ3Bg8HXxk12NrRhSZ+LTdRcqQ5BQL7/s69C/KV2robWu
	vNcEmA/vXI/C5ZSpapQ==
X-Received: by 2002:a17:90b:33c4:b0:3b4:a6ab:b841 with SMTP id 98e67ed59e1d1-3b5e0672658mr6075044a91.32.1796513566520;
        Sat, 05 Dec 2026 15:32:46 -0800 (PST)
Received: from asus-ux3405ca ([2400:9800:1b2:7178:4a34:8170:1f5d:d8ac])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616632796sm3124422a91.1.2026.12.05.15.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:32:46 -0800 (PST)
Date: Sun, 06 Dec 2026 06:32:40 +0700
From: Muhammad Huda Nugroho <mhudan21@gmail.com>
To: Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
 Jeffrey Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-ID: <20261205233240.sk88R%mhudan21@gmail.com>
In-Reply-To: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
User-Agent: mail v14.9.25
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list

A reply I sent a couple of hours ago left my mailer without In-Reply-To,
so it reached the list outside this thread. For the archive, it is at:

  Message-ID: <20261205232510.MxJpT%mhudan21@gmail.com>
  https://lore.kernel.org/mhi/20261205232510.MxJpT%25mhudan21@gmail.com/

In short: the same downlink stall signature on a second IPQ5018 board, an
RG520N-EB on the generic modem_qcom_v1 table, where enlarging the IP_HW0
rings to 512 removed it with burst mode left enabled - and where debugfs
at the stall showed the doorbell had been rung and did cover the queued
buffers (wp ahead of rp, db >= wp), which does not match a cleared
db_mode. I could not reproduce the stall with the deeper ring either way,
so that board cannot separate the two mechanisms, and its link only ever
reached 25-35 Mbps. The untried combination, if you want it run, is a
128-entry ring with burst mode disabled.

Sorry for the stray mail.

Thanks,
Muhammad Huda Nugroho

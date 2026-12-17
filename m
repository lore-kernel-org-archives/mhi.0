Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=PobA/Opfzp34FSBF7EbeNfk4vlhQuLhxO0ep9Hlu3mIzhig3WIc5hXOu+/RdAY65ToaV
	 rbod1HDgsVtj175WYT72AAIlQs0EgOJ4S6WQV5gsoK3uF9FfxCaypWwOPSkxBQUe8sJAv
	 s47tTMHodhJ9lwFiNtuUijtKLPgXFSrn7tN4yD21QP4RSQpXik1rYbbI2U5qaZtle5wA2
	 MbK1EGXBGyMYMnwMibASkH9LMCCH4CuAh1uxl6SudSzaQBIVD5i3AC4yIJeF5SdkbaYgn
	 +9zlromATSWAAW6D4E0u+OElNnm0lY4TI3d+L3tElmcdbt0IP4JA6TXA9yb9zZvGHnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=PVrYVlhaafF28UNFSBs9wG8NrsCVjaMjO1RQqtD8U88heylKviueQykvwcOU+kcR2xEL
	 UGvtwNlqLSUMeiHBwOr1dtioKciAawyViHhCixNTUAB2zYeGFQpl5lqEveMi/35hj7OvX
	 cJgFNxcsyX7qK2Y+bN+XhJACvIeugK5IBJ4TQB+HIS9I6yHOXhvslCm/tFHhAWxrxCAh5
	 Prn4LeG28OvBFwj5tAPeywhV89yKwdenL+Slyu5N6yG4M1Hiq/J4frvVR7EWJEJoEgx/E
	 E+yk+46yrOh9nUmM0hs1cQixPcaobqV2mtTX1tVUJJBcpgP+YlgIOmLoiD7383StrUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOK9/y9D";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDE8606A32E
	for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDE8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOK9/y9D
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so271462f8f.3
        for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=JOK9/y9D5h7PqlAjKSrhB9mNVOXdT1JM80t0jqCOywpsIhso5Xyy7ALvVwkaa7v+Ug
         Syz5y6UEk624lJK6CrQ1IVEEI18tbbi5SW1GzxKJfKN+CzxW+NyFQ9v81t6LVdUU+0q3
         ZKh3rokitG69GZvqlEXM+7RBPy6CT+a513TmmjRUpIQAtrnafa33bEKb+CkN+1U61pg3
         hk4k4uAOaELXRMg/6/Indu2//s6gfDlLyVHNuSlmlhavhjak5lmF1jJPMC/nthhwJfPN
         AtnGutSE4fB6I9Paqgs+391MSusFF9EhbyOllyp6voxtjzfjh3/TFI+N6IEhbeNNCYrL
         +cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=KkyGGO4zzTrrVBS2MO1IdUXzgMPY3s89RirOz3WseLIXZ7/Sm3IqbZq2ZxtCL0fn17
         VR9f1drUFullAOaBxw2A/Tv8Oyn4BWzV4v8TC3f/348Rsj/x5b006/09t8CgSX3QUpmE
         o2FIrZMNXBF+8wIZAW169CV+7zkPLkfmJlMk91xFClo3L1mNmGrKgyvhXtZCFlSlm6FF
         zD8sOWfqQVbW7UTMr1D5KH7Aj2SRiev5QOBcdWvlhxzmIg+2XQf/6P5rpI+o/qxkKTw0
         9tI3pNWbzk4VLj8049eZSQ2E1EFprubwQO5WnAjeKKP5y20yb11TUzRgPsgFCmzt3Hyj
         5z0A==
X-Forwarded-Encrypted: i=1; AL+hErG34tYwiEZaYglVk74Lsty46r4HrTb/PnKQRd9gwY/TPhZDyPsWGoWlgs7x7Ozm31r7NhA=@lists.linux.dev
X-Gm-Message-State: AB4q+uFwZLeHmolDNIy0LVSh/1JQxNM1i1d0Bv0UHfBzJ0cVhEk/VAeH
	e/r/TMVWM6xJ3GcjfpFVxtkZ/9bJJVWDHfJkYHkWhBWVR4kc+q9tuExO
X-Gm-Gg: AZFdTZfo54fNmz4dSv+xANVUW1cRZo+LoM82r5skVvtuYXOdGNfy/hTKpTBjgtrsMpA
	ThFiu099EYmD0WQG9qKbTJhjYQEynHUomAKpgm8uxQiy8ULkw0VdLX+60N627BCKNss7wnycpIq
	yCwTBZbzBWxDWSyQUNlPapx+dM9fH1jz/a6nu8eFcN1FXAppXwnymIdNGilWw4olItscbmAewhA
	p4F8XiazDrv1eL2A5G0sqEPhi2a5CEfqt7gSqIFz1st98o2D6nttUyEld5/iN5s/bf6HEOFs/qs
	htg4D/xMIyQNt0Yk6uyNpv2tUVjSPPWBaxOHoT+MfiwAAvqGwyswCDhssC+HCYiF+/MEcuGdD0/
	z3aSIGvlVH27cBe8Lr1NbmkRzXV2tEQAx/xrw9HW0UyKE52ceCgiglTmpHwOXR1zibLFZUxB50e
	Yyo7U+ne6XDYD/yhUo7tuUY1VQUJLGocf+DTHD+Mx9+gnksGSjEhp6WARv1j+vmNvD97i3jTr/j
	zt/PRjn5zOtd2LEzqxuT/1DSITX1Oww9BLap9U+EzXXhcu09Tn7yO7VRs+rqlWwm1md2quxzHdM
	q4pL26h+8Ewyy7270W11GDU8EWZcE4Er8Tyc3SirG9rDT1u+bFUKERqhTSsE4QT216eK+soG3hR
	2I10YNxnNrTSHlhR6xVoUlofXcUJ1RbcstlFs2Sc7BXYHJGzK3fP1gV6l6ZOnJl+KoCH/jtHrCp
	qRxlKjyhD2DVxx+Q==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter


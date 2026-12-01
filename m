Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145006;
	b=N9St+no4xeQ/pjCH6joLlV4JvIcvegypH31aW77tsdh1tNgqaBQwrUjd6L5BNOJoTUci
	 Q0hKR6+2UeqQnlEs65C6xoqhtXjIg0BaGdZnlPqGnADpkMfYY0RBiRKIj521XR0Y5O3uL
	 +S919iRHeRxersBjVWg0kbsP9N5RqllirfuIacFTgiyTjPzqO/kTTsSuH/E3OJ56k53/v
	 9idFZjI7KTDInyvjTCZCT5JPrW0ZHzSAZlEaO1H1nveu+1n1yJb66S7gjNwd8oXqlf9z+
	 yn5aI/0DJCAoX5mYi8cZOi3VC5WctaANEixkWtKxguecEhsJ3IoZG72Qf4CsFS5PduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145006;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NFTACIpWfFG7yhHVgVJeoMy5dVp1Da3VGKgZ9W0aQN8=;
	b=iXtslpZlVGYfj9ht8n/4dmLKmotu1BNRq5bjuyYhcOTQ8MdzaS0ACf+r+zh++p6r9YLK
	 rVMKR0xm2gm6v1w4oJjNwPX/FE/dO4gAPtaSB8hw22WiokdoGJ/LsMoQUtR3QqywELwW8
	 iTjYJZfpFhNXnpbdJTo6DHbQ+My6hZkVLAA3LmHWvb3ZKGQpnbt0ffoT5etthYljb1p+/
	 xnEdeH70Z6mWkMV8iG2Dw+XFD7DconcAwMKM0AGZYXlS0rnHl+pzxhdngEH0MIM/Vs0r7
	 KNIFjmcAoN3N15zqi932mLprBiWH6OS0WPR4divvT+mbIyXduNd8T/LPhhvJX2VdJGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGPyuFZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4ED0606A322;
	Tue,  1 Dec 2026 17:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hGPyuFZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74A371F000C1;
	Tue,  1 Dec 2026 17:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145006;
	bh=NFTACIpWfFG7yhHVgVJeoMy5dVp1Da3VGKgZ9W0aQN8=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hGPyuFZv1BltdExJZaBX6jr21gAi8nhRPM1yBN243mileHrF+8/U/Ri8mBJbcNSb9
	 jIsM0/rTus+bh7KBJLQfx7AmiUm1qYAWaPy1qhqpRSs1oSKaaWK8s8R6aGCLcCEvwE
	 GNKzpsM52283gY5w7mTbHi0c05ozLAji0PXg7R9zZZkwPlMuo/simkdFLSj4NJHGq7
	 fUVaBWg1wtz02diFUW2Ihrcpy0JqFX7yOaywYFBmxeRwYa268w3Sr3Cq9mgkG8hkW+
	 6o56uAF5VXfxkS1aPlVk1f3kZ5VStO5PXCfp5S5CxY42o3yGr5Dv+EshTX0eMVyCA1
	 0vtp7Cz8NXAgA==
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH RFC v2] bus: mhi: host: pci_generic: Add MBIM-mode
 config for generic SDX65
From: Manivannan Sadhasivam <mani@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 daleyo@gmail.com, Johan Hovold <johan@kernel.org>
In-Reply-To: <20261110-mhi-sdx65-mbim-rfc-v2-1-f1d71a5ac9ab@gmail.com>
References: <20261110-mhi-sdx65-mbim-rfc-v2-1-f1d71a5ac9ab@gmail.com>
Date: Tue, 01 Dec 2026 22:39:59 +0530
Message-Id: <179614499964.121678.13541281586934066290.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2200;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=0Ob1qSbUBEPTnSWoMivCjZY6Ey3S3NKKQAhKTNNDN0g=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDv9qRE0Dklq5j8LlJGvUy+9Qe/y5uMdJbke5m
 vm5O5+mmCKJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw7/agAKCRBVnxHm/pHO
 9auTB/0QuiavrKPoQN+RpX/aGAuC7KCX+mgC9ZBk+3sFt5c9XRQ22TrY2Z/+rp+VRuGzpB3IXxX
 zh80pvmo+obTG2s2JHWRDE4wUN3WDClsgNEdNUFPvXeww7/8MhxcAKaG7gbn2eO0G2UNvENseb4
 BAz4TbtuFaaG39AaLzMG8UKis/86WofXfdEgDXIWyA41uLHZ6aqj7HWArVehmjiIlIMoal5zlkv
 xokZQgwG31nOdFX9vj//csch7RZ1izf1gAdM2+ypSOGJSGEa9aVWLADEupzF/+45al1teBgRQxY
 tnNLcR3M6oj/Lmbg+FNcsUGczj753n831kNcQGtYTWcLt1D1
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-10 20:06 -0500, Haipeng Lin wrote:
> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
> firmware it ships with for Windows.
> 
> Control is MBIM only (the QMI channel never answers), and data on
> channels 100/101 is framed as MBIM NTBs: the modem reports a WDA data
> format of raw IP with MBIM aggregation, up to 32 KiB downlink.
> 
> The generic qcom-sdx65m entry names channels 100/101 "IP_HW0", which
> binds mhi_net. mhi_net expects raw IP, so no data session can work.
> The MBIM-mode modules in this driver name them "IP_HW0_MBIM" instead
> which binds mhi_wwan_mbim.
> 
> Boards with a Qualcomm-ID modem in MBIM mode have so far been told
> apart by subsystem ID, like the SC8280XP CRD's SDX55 (17cb:010c).
> This modem carries the generic subsystem ID, so select an MBIM
> configuration by machine compatible instead.
> 
> Like the SC8280XP CRD entry, reuse the Foxconn SDX55 channel config
> which works with this firmware. The MRU is 32 KiB to match the
> modem's downlink aggregation size.
> 
> Tested on a Surface Pro 11 5G (Surface_Pro_with_5G_11th_Edition_2077,
> modem firmware 251216-DE-dc49bb9-00197) on a v7.2.11-based kernel:
> ModemManager registers the modem on wwan0mbim0, uses wwan0 for data and
> wwan0at0 for AT commands, and connects over LTE and 5G NR.
> 
> Assisted-by: LLM
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
> Hi Mani and Jeff,
> 
> A follow-up to the RFC I sent last month (linked below). 
> 
> I tested the Foxconn SDX55 channel configuration on this modem and it
> works, so v2 reuses it like the SC8280XP CRD entry does, and only the
> selection is new. Hope this makes the patch clearer.
> 
> I would appreciate comments on whether matching the machine compatible
> in probe is the acceptable approach, or if you would prefer a property
> on the PCIe endpoint's DT node (although that would be a bigger patch)
> 

Sorry for the delay. Got held up with business travel. I've just replied to your
RFC: https://lore.kernel.org/mhi/179614425365.121678.10359650275079684909.b4-reply@b4/

- Mani



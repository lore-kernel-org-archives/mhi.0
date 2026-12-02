Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214903;
	b=smZUOoyfVCVl40cwLqGBoNNAocB0yrtLB1+o2xsgFFZkiRWPIwUuEL2zdZngIi0feZzV
	 taWe3N05Es6UoTkb06ge7IgnszEVEMM6FFRzUdpkYNTQ6w3uWKlJUmaHTdWSohGHsI8mw
	 NDA1ZCl7GSB7nm8MrTH+c4M2HbjnHVBQps36BjOqA1+QmeRShsd5AoFY776YdMHpwfWm6
	 o/TBn1MCMN3OMko8b2CC9ITtFTs5+eTgWqDpD6pjd3oL36978jC86VipbxzAizspB4pEh
	 lGP0DAnjHjodVwjikVZAsyknw8pPyHlJB+hP7O+y5JIDE5WE4YTWIn3snXrT4cnJqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214903;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Ft25AYQEaK5phSXpvI75wxZQessZYrHapNveXjnRekI=;
	b=1NES4O93BwyvWhchKgXc7RW0igFH9mxw1uz122KrpqtG82qRm4wVUUStC/3FioV/O3kc
	 lOCJkn0QPMic+eX5XPfPcJbfYg9p+SbMx2EDmpNLQUY+SR7SoW8N2pGClRBEq0VE8SsZN
	 2TH1um6J+rBcPq1KjkJ6zWYDEUuc00uVd1jMNMQwX4VP3GyrA69RID5MUvuFqkT0X3vLc
	 sh9VTrg3X1cACYuTyS/Im8OdL+6f33G90VlVjdSodydhakf0nNua2YJsuntgfMOMXbxlT
	 r2eUQtPdebfLAcBpECiFzMVgo0YgUO6YOoNJ4ic9PRf0dgTns2gGbtzfHzhsA6/hZfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jyI5mM/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F865606A31A;
	Wed,  2 Dec 2026 12:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jyI5mM/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4FBA1F000C1;
	Wed,  2 Dec 2026 12:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214903;
	bh=Ft25AYQEaK5phSXpvI75wxZQessZYrHapNveXjnRekI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=jyI5mM/hApQfvxYekB/0VqKPGwLwBLV3ivezKNVXkaCtMYCllOUfMxvVtZTsawAaN
	 33Bgc3Cv08Jg7ctIiL/2jhtLpSCmfVQ0oifhe/PkGjsjD3DkdjHpOCFiQkANz/xHSI
	 wv0z3xcP4jq/M/Aer6gqXcItHbNlArIIwU0mxOpr6+zfkvUkOHLKhfywzHnZt+IdYZ
	 6qcV/KKVANPD6vqwvoJIyS9NGkTFzphcjKk9CCEtsCUv0uYvqxHsTJ9axFPV4DoxNj
	 t3yPSQgHzjjfNQyfZvgAbKMuSh5f7/TPwZ/VhzomdceTgiZxalp2C/TGbSUI5OFGZy
	 dhYtaQ1EbtkCw==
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
Subject: Re: [PATCH 1/2] bus: mhi: host: Add debug port personality
 switching
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hongxing Xu <xing1989093@163.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261113122302.2174-1-xing1989093@163.com>
References: <20261113122302.2174-1-xing1989093@163.com>
Date: Wed, 02 Dec 2026 18:04:57 +0530
Message-Id: <179621489715.121678.14518375286007654310.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3058;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=cBurJ5GmtxYJpmc/uRy3WndZZo4ZknUTapA6fcgk4F4=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrEBBzr8mVmWvmlERwtnonxWMvWzGGAi/P18yWI
 0wDXPURGwWJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxAQcwAKCRBVnxHm/pHO
 9W4JB/kBSo6HMYucuq33pVx4GQq4ItoKR4YNveKTuaqoxdMXv+MyAeEjl5bNuuIO1Bildajg8H8
 eQhb/23J2wzZ1HHfbXEztSot1LKRqW6iDQTtWpqRGHDwWM6A7J2SqJRsz97J5/BpevbfiENEMJ1
 TNBpDSG0l0jhs518Otx6jUbqF5MpdtQixNS0BHlAOU9jkDQjXkJ5HojqSYzMfgSOVVJowaywPjE
 GHA7EZfvCK9TFcJoIMT1Ived61TRqehK50InY77+oxoT6j+8imK4kAeeIzHSvgRYQUcmcw6+leG
 aZf+ReCmqxnpZzM/MMYorhUkiw5iQoCKMtg2LFrkXeucNp6h
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-13 20:23 +0800, Hongxing Xu wrote:
> Modems expose two different sets of MHI channels depending on the product
> configuration they are running. In the commercial personality only the
> channels that carry user traffic are usable, so the host must not create
> WWAN ports for the diagnostic and debugger channels. In the debug
> personality those channels are active as well and userspace needs a
> device node for each of them, e.g. one for the diagnostic interface on
> top of the MBIM and AT ports.
> 
> Which channels are usable is a property of the firmware that is running,
> so the host cannot know it at probe time. It has to be told at runtime,
> after the device has booted into mission mode. There was no way to do
> that: mhi_create_devices() unconditionally created a device for every
> configured channel whose EE mask matched, so the debug channels either
> always appeared or never did, depending on whether the controller driver
> declared them.
> 
> Add a per-channel debug_only flag and a debug_ports attribute that lets
> userspace switch the personality. Channels carrying the flag are skipped
> by mhi_create_devices() unless the debug personality is active, and are
> created or destroyed when it changes. The flag defaults to false, so
> existing controllers keep behaving exactly as before and the attribute
> describes itself as having no effect on a controller that does not
> declare any debug-only channel.
> 
> The attribute is part of the bus-wide attribute group, like the
> existing controller attributes. That group is applied to every MHI
> device, including the channel devices created here, so debug_ports_store()
> accepts a write only from the controller device. A write from a channel
> device would otherwise tear down the device that is executing the store.
> 
> Device creation and destruction cannot be done from the sysfs store
> directly. The state transitions create and destroy devices on
> hiprio_wq, and pm_mutex does not exclude them: they drop it before
> calling mhi_destroy_device() through device_for_each_child(). The
> request is therefore queued on that same ordered workqueue, which
> serialises it against the transitions. The store flushes the work before
> it returns, so the ports are in place when userspace regains control.
> 
> mhi_create_devices() is split so that the bidirectional pairing logic
> has a single instance. mhi_create_device() takes the channel index by
> reference and advances it past a UL/DL pair, which is what lets
> mhi_update_debug_devices() walk the channel array without revisiting the
> second half of a pair.
> 
> Signed-off-by: Hongxing Xu <xing1989093@163.com>

NACK to both patches as they are fundamentally wrong. I don't see any sane
reason to guard any of the currently exposed channels to userspace, certainly
not DIAG, which you are guarding in patch 2. And the reasoning you gave to Jeff
were not at all justifying (atleast on why these properties were exposed as
sysfs attributes).

- Mani



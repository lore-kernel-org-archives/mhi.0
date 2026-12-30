Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613078;
	b=M58W12AS6zK9Rmbi6sKE3XNIxPUultKCa8jzAQz6vZqua9ao+R+SlDddt8zInMDwGO0K
	 lojJd9sVztcx5gaWEiNnncNNVh5FB1jVLA7WobGvKczchDGi91x3FEDyMfgY0BhGRTlPg
	 ASRgJ7TT6p+MQS81Qy+E528c5yeB4Qge01IaALyQ3AR/1ULxl8pq5PEND8B62VlwJNo+2
	 6xKAObsC+z6oRneCnDvyVjOqwPccqFsANO0J1p2mp5sSZMU1YHrLW/15EMXdfr38hW0ov
	 aSv1QJuXV4e78jCmSdMgAOfqtU8235xMPSPCgUz5adqJOS3MIdnIJ6pa5GrLd8zdC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613078;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=3TcduSxVe2Vq9hv3wBYJCSdvf9+hOlesrvvSVWGV8LQ=;
	b=RYcglNyrAglVYKNnBFd9YTqIDSw2EIuHzH4zTcuxrR5D5cYoUMJjkS4bF/jtlxzvOux/
	 iSHhWZlR6HyxgsYepyQT84G7g/JLiesCxuLornm/DRrF1LM8QRUMqZ2oDmzWUO66H/Nxn
	 YMoGjSX1p/rYFfG0cHQW4QZtUcE3iM69icLscsWyO2/mhEvNPo+sweb8tnmdxOkyvDv+a
	 5f2foCoNSLZ0kj7xPhxkm74elN0i/gLZ0aR3TKKU6JLcfjibckK+0aYFX7L/DLs7fDJjR
	 3A90gKDHjAlGkt+HcBX9GcrOADSz0w/1u4kVspYaO4MHzhb5Lpjomsy/rhRG+QZPQGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKaW0TMF;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C042606A68D
	for <mhi@lists.linux.dev>; Wed, 30 Dec 2026 06:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C042606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mKaW0TMF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3T
	cduSxVe2Vq9hv3wBYJCSdvf9+hOlesrvvSVWGV8LQ=; b=mKaW0TMFJbxCyYIHN9
	X2PgJlfGnKNYkXSEfcjfnUNTwLZvJTqIvVvQzStFGCn5RKg1C0GvsVSaenedJsb6
	4ZYiSHgWuWVSb8WPiKTh91rzhtWyhb0qgStHAiVfY1/bUhL/wDZt5RkfFkCzIagQ
	FClLAlVKxVwEGXahuvnfxhyus=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wC3vxNEqDRr8gBJSQ--.59756S2;
	Wed, 30 Dec 2026 14:44:24 +0800 (CST)
From: Hongxing Xu <xing1989093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] bus: mhi: host: Add debug port personality switching
Date: Wed, 30 Dec 2026 14:44:07 +0800
Message-Id: <20261230064407.1210-1-xing1989093@163.com>
X-Mailer: git-send-email 2.40.0.windows.1
In-Reply-To: <6b3fbc60-34ec-4b7e-bbc7-84a0ec5d496e@oss.qualcomm.com>
References: <6b3fbc60-34ec-4b7e-bbc7-84a0ec5d496e@oss.qualcomm.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wC3vxNEqDRr8gBJSQ--.59756S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFWDJF4xJr4kCF13tr1xuFg_yoW8Gw4kpw
	s8KF90qr4kWw1fAry8X3yxGrWSka95G345GryrZ34jvr15uF9F934fKrW8ZFZ8Xrn5Xr4Y
	kF9293sxJFWkAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UZiSLUUUUU=
X-CM-SenderInfo: 50lqwiqzyzimqt6rljoofrz/xtbC-Agk4Gs0qEho7AAA3L

Thanks Jeff and Mani. You are right that the premise needs work before
the implementation details matter. I will drop patch 2 for now, since
hiding DIAG on sdx65/sdx55/sdx24 is a regression I did not justify.

On why this has to be sysfs rather than the existing MHI debugfs: it is
because MHI debugfs is not available on every OS image. I checked stock
Ubuntu 26.04 and Ubuntu 26.10, installed from images downloaded from
ubuntu.com:

  $ grep CONFIG_MHI_BUS_DEBUG /boot/config-$(uname -r)
  CONFIG_MHI_BUS_DEBUG is not set

Since not all OS images support this MHI debugfs interface, so I did not
choose to mhi debug fs method.

Let me add the background and purpose of this patch, which I should have
given from the start. 

We have an Ubuntu OS Linux project running on a QC
SDX75m chip. The current MHI driver creates a device node in /dev for
every channel we configure, including DIAG, AT and ADB. These ports are
very useful for developers debugging a WWAN module, but from an end
user's point of view they do not need to care about them.

Our goal is simple: DIAG, AT and ADB should only be exposed when they
are actually needed, for example when capturing logs or when a developer
is debugging, and hidden the rest of the time so that users do not see
them.

Given the above, I would like to ask for your advice: if this goal is
worth solving in the kernel at all, what would be the acceptable way to
do it? Any direction from you is very welcome.

Thanks,
Hongxing


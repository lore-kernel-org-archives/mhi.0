Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142747;
	b=oKywpQ+fTWibhuW70SrZXUBbkRy9fefxIzuNOln85rArfikD4Ld83q27BWj22Hbo7+a6
	 JBnTh8zu2AArffodlTNeCEaR/Oqz08s9rmfmUAhR2QKuZGncQnny+i1CHLtp+RVLjjTA7
	 QWAMqZ30gFRos1tDI4IDeuZdcavmOSRbEKJ0UepSH67anq2KsdWvWHRmaQiZUaRyZF8DC
	 TPnVtFFEY2bIgY+Bqr+rYxQkallGoYmXZAM300Qpw5es051rR8fBp2rrzIVxe7wnGtd6q
	 AFZ8l6D/yA1fXn47qnjFknUgpkmWETe/cfe5tkUKkZddSi4YH6pjBenAo/Se0gaqdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142747;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=KGh2fw+A0RPaNsAao0NrLd+LZ+aCKs5fAU2vQ/uw36I=;
	b=NATMjFcJfKdAN1wdUMxh0MtcjTE4mE1LwgzZKP1yR1TfEKGRwHIqEhJsJSmb9rkNZY3J
	 BZx8AnE8oaE7Kh/eoEcXZv5hDZ/P4y9TUbZXfS00189Nbo4jMTZFYkYvvi4wQNbJKYkLU
	 M72a61xAqNDCTha/tjGsdtsmyq829W3cvRmeVQcKifdrRLqoVpIfn9E7fHsx81r3jbpan
	 ggS8yXsA7Wb5pLXvJqK0KaWIhpMKw11hhMZS7rReOAJwVld0in2o6PB/1pRm2GCMtgKxL
	 d37KMEqyc4K0ZxerJHNdXrcrMhh5lwVu4aamH9v5Xcxc5i1uZBMWWGfvS9ITjsXh7gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtuUgTCl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86723606A31A;
	Tue,  1 Dec 2026 16:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtuUgTCl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2771F000C1;
	Tue,  1 Dec 2026 16:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796142747;
	bh=KGh2fw+A0RPaNsAao0NrLd+LZ+aCKs5fAU2vQ/uw36I=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VtuUgTClAbQ18DPIGKsVBWrvZJ2u/nKCsPmw7Tw0Dy/NGRqZnbqoj7bSGU0eunhh0
	 d1Uthi+a0AWAE3QoiKvG/qwOSZE+NCCqxctkrZqKMvRZq3SFHIhdqsrueVXD30EpdD
	 zoiKMlb5jN4a8gXrllIr4dMcfl5rhaTmdYXY97xNZXA9wpdKK32xakKuW9XCsQ/oa2
	 4fjtfVf7lL85nGOL1zkstarvQnGywwPFymt2du+g2LLHS3IPRwhl1WDd83esF1KxKp
	 lazVFGeYhlTWYm9UMoIm4QuzwpEUqeGBpa/hN11fCh1MwHefmZEkKJ67EOXh2miBbS
	 0W4AW2/hSTQig==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Myeonghun Pak <mhun512@gmail.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ijae Kim <ae878000@gmail.com>
In-Reply-To: <20261011185134.1759331-1-mhun512@gmail.com>
References: <20261011185134.1759331-1-mhun512@gmail.com>
Subject: Re: [PATCH] bus: mhi: host: Shut down the health check timer on
 removal
Message-Id: <179614274461.136094.3985721493614541194.b4-ty@b4>
Date: Tue, 01 Dec 2026 22:02:24 +0530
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Sun, 11 Oct 2026 14:51:34 -0400, Myeonghun Pak wrote:
> The recovery worker rearms health_check_timer after a successful device
> recovery. Deleting the timer before cancel_work_sync() does not prevent
> an already running recovery worker from adding it again while removal
> waits for that worker. The timer can then run after the controller and
> the managed mhi_pci_device have been released.
> 
> Use timer_shutdown_sync() before cancelling recovery_work. This waits for
> the timer callback and rejects subsequent rearming, including rearming
> by the worker being cancelled. Keep the reversible timer deletion used
> by suspend and reset paths.
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: Shut down the health check timer on removal
      commit: b272270c1ee9533b483f191a34549b4f573ed339

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



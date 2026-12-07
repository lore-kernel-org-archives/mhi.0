Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639089;
	b=XplICumaAd+90O9D5O+doorJPhqPOunukp69GGQoDftLp7qXynuwsKcsbT3KKx5ELVat
	 Vc+8nx2tF95Nl0+/U+KV7jVP4LT7pyi025nXdnRouuW4eZXBDwoZEZND+IfpH5ATqCqh5
	 xjbHfGdjJHGAU6ARzqO68yoNTsoE1POC0DM21Rt9VEz+1YiFVbjW/tOZ0/S+aYpvKT8Ks
	 OZIR58podXfqIok5OyoCa0rEaLgzk8xvTCq+BR+saI1bc4Vt1xdZJzhB0gD3yb1Hd5P/i
	 WqKulWD1o1X5A5q1dqFIDUsSD67W2av9BkZuktSqG2V+NvpBuqWCyPAqZLZi/Sg7tAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639089;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=HE0aPeZ75myG0J+tR8sq3W5hgKMQgw/9t6LytODr9N0=;
	b=EjcabcIjz4JqGmg+oXpQtMI1tTwq/og56NX8wJeKBxmDi22++mB9B+9qfWw3JwUG4j/3
	 nhJVnryxzO7JBJ+1wUeLKuJ5o1l65YbzSwnwgpw9zG4MtyvxuPZ7xx4XVMuhmFkSD7Try
	 MQfmwDPW7YmxjWm90Smuhw4/ZzOy7+1ZpLUnGy5HYwMEfbe7qTqY8iqAbBPXRvESfTer2
	 X6y+URfCfSW6FPiRIA8NWf4aOv0daCQ72ftcZmxHS0psSxd673XFcNp9l0nm1JUaD0vrd
	 KI/UC+C4E17yJfkDw5s0sOrDOxuv3PUqoH0LgwLx+2ie2qBxDUaY9yd/EE5KYrztlIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1CYtS68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B1B606A31D;
	Mon,  7 Dec 2026 10:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1CYtS68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B661F0093B;
	Mon,  7 Dec 2026 10:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639089;
	bh=HE0aPeZ75myG0J+tR8sq3W5hgKMQgw/9t6LytODr9N0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=j1CYtS68rQWHkkWDPq92oN01ayPRmpJQ80v64J7DLKkARlmdr5LpuT5H8h2XsvB+6
	 qjxdWXhaT/BkZGBnkCoT41CckGn50s6DSUloLXuVgfnfT+bqeaCBs8jkCQcTzoIEVX
	 REYMuhxCZ6LQm86OZWgnFmOQfDvIlXBuvJR1QYEF/ItVaD8MZjyCY2fd8GivdHLf4e
	 iVNBpN8/9xUY9hPWM2Nf9VArP65fqpx7CMt7TrYidslvt8xEV5wiVit5ZqL9/rHT4G
	 Wins8nwMSBqaMJkdNATrVWGU/Li6KrrdC2jROU67k9fWgr9ulCcPfXk8+bithSGtBb
	 roCNPBA7PCNGQ==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Haipeng Lin <jimmie.lin@gmail.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, daleyo@gmail.com, 
 Johan Hovold <johan@kernel.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261204-mhi-sdx65-mbim-rfc-v5-1-d98d85fa2d7d@gmail.com>
References: <20261204-mhi-sdx65-mbim-rfc-v5-1-d98d85fa2d7d@gmail.com>
Subject: Re: [PATCH v5] bus: mhi: host: pci_generic: Add MBIM-mode config
 for generic SDX65
Message-Id: <179663908681.52732.2917096168405365757.b4-ty@b4>
Date: Mon, 07 Dec 2026 15:54:46 +0530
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


On Fri, 04 Dec 2026 01:02:25 -0500, Haipeng Lin wrote:
> The Surface Pro 11 5G carries an SDX65 that enumerates with Qualcomm's
> generic IDs (17cb:0308, subsystem 17cb:0308) but runs the MBIM-mode
> firmware it ships with for Windows.
> 
> Control is MBIM only (the QMI channel never answers), and data on
> channels 100/101 is framed as MBIM NTBs: the modem reports a WDA data
> format of raw IP with MBIM aggregation, up to 32 KiB downlink.
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: pci_generic: Add MBIM-mode config for generic SDX65
      commit: b5c67b7592d51a95abd6f6eec658d4f6c8f3db55

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



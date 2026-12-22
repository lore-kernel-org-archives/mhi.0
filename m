Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965962;
	b=gdMwmA5TfGh782tVSllNfkjD1sj1mvZ+20atg9w7aMoOs9c+mxIR5PSP6iYY6oc2c9lX
	 +nDgJcq9o4h2ctREpqH0iIXpHwLZtrBCW+9jMmMMvrXa+Btu0xQfpsnarJ5iqCZDTTrb/
	 NvC2cM85GgaxQreLUuPqh3RWBmZKMm4zr9O8zXb8f9tHKEkh2Mv6qbZnN+qpCBzgOWOM7
	 WqWgwWX3uvycADLWVEpG1WEffb3E+hJ/ZIYMlq+S02RiUIRnMBN9YWOeRLl+bTCHdqIbp
	 nXIBYpBOYj+NVx44EU93jk/X5u241Bm4Jg6AHbX3bV7qIjsj41SUWcVVu4FWss3kXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965962;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zPevEG7sDc8NUJVNCaGH1J5iJsm3QbJLWF2gle0ZYSk=;
	b=qELRWE5bZgz3kycr/USODxWNnOkM+lIe47zZRRMVaWcmCpCoTvDoD7ImCpfCQ9dmczyS
	 kBS42gf9cONLdI4w18aXERGrxFhl2Fcj1uNF7J95wU/WDKLtllP6b3Sduhr7QtnSzGP1f
	 ukWyJvfC9H7lTnSpW1WXk5ZJhWsGB5G4HS8F6efvoRdQRZFyFVvbcSKBvSHRHBIIk0xSQ
	 Ldpu8725h+2goeY9D8r7HU8+7c9fJUiuVYRqPiB9tTWErO1yAIArDn3oz9ZchZEjNSkjj
	 7ZEwokyQeP5GsJg0Lsk6BYzTVveav1/VIOXn+StNw3l0GG/LsYhYkqIpr7X4CFtIQCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYvPREn1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAAE606A31A;
	Tue, 22 Dec 2026 18:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kYvPREn1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FEF11F000D9;
	Tue, 22 Dec 2026 18:59:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965962;
	bh=zPevEG7sDc8NUJVNCaGH1J5iJsm3QbJLWF2gle0ZYSk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kYvPREn18MhWGzHeUguK7HSXmtYOneXMPrOaES+0OQz4WYg/FWByg09VH7LC+U/UI
	 evWM7sJQsUPlIqItAu7X5jyt8TPyMQoIBaMfg1e1sXiqbRpm+BHn1u7s2acORmsYe8
	 0uSoFYER8AERQ6GCXhfuK4FYfw1hSz+6ppwT9KyTtG6TUmqGU0L1wvkhuSARondkCR
	 puzztrCXLtoBywm9bHI2Sf1/J6tU/6KP26m2+WvFO64fGNGwznod4Z+mc2/xR1LYhS
	 bXqCIFmgmRiviRikPqqcKbHu6vySrK5bgkarJW/jJEvTcxcac1TN/6A1uQBEhjvbh7
	 g4R9WByHrQfig==
Date: Tue, 22 Dec 2026 10:59:21 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 netdev@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, Jeff Hugo
 <jeff.hugo@oss.qualcomm.com>, Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg
 <johannes@sipsolutions.net>, Krishna Chaitanya Chundru
 <krishna.chundru@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>
Subject: Re: [PATCH v11 0/2] add Rolling Wireless RW135R-GL and RW151 MHI
 support
Message-ID: <20261222105921.5f231ef8@kernel.org>
In-Reply-To: <cover.1797938360.git.zwq2226404116@163.com>
References: <cover.1797938360.git.zwq2226404116@163.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 19:30:35 +0800 Wanquan Zhong wrote:
> Follow-up to v10. Address Loic's review: MBIM SKUs use IP_HW0_MBIM for
> the hardware data path (mhi_wwan_mbim); SP QMI SKU keeps IP_HW0. Carry
> Loic's Reviewed-by on patch 2/2 in the commit message.

## Form letter - net-next-closed

net-next pull request for v7.5 has already been merged, and therefore
the net-next tree is closed for new drivers, features, code refactoring
and optimizations. We are currently accepting bug fixes only.

Please repost when net-next reopens after January 4th.

See: https://www.kernel.org/doc/html/next/process/maintainer-netdev.html#development-cycle
-- 
pw-bot: defer
pv-bot: closed


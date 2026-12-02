Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186663;
	b=AhGM1gD8ZdWZ5Ae9sGyzl+aIONYWsC0Y2M8B5SNdCyHpHkQwFx2L/+hoz2exkMpBHGof
	 hqHJdlQhzzbtADHfi8Iw7wUN9AFn16H9t6L+p5QOcTODM49dn9j4uPLsbBa0Gak5aTTki
	 D7N/VV6tq0YnWC0ZtKPgXVPo/484y6EPIwjJ7ldTPCOermjuJZ0u1HIo5OP1MjWGUV5+D
	 tNXBKiW9BiMjbXIdqY+Tpcgx8DNRl0ydPUdqNxm+Hpe3VISFAXFX3mOXqUuVOsVVkRWXF
	 WVdtrkVSfHEPcBeJIpnhHsT2y/OPe59G+5IkqGgsBH9wUemJhcE5y7QdblSN4rcu06A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186663;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=SSUw51wJAqxPNN0cGR9KodqAkg/IE3tX5y6zgd6ZBCo=;
	b=ldyVB+tKkwFR+hBeAt5yBFxL15wsg3XXohFqrye40DxRwtJ7hASRnTE56m96fhxR7bj3
	 GG9yrxWZXO4rv4fsi1UNC6o+iFKnIcI6J0KFmK3+b9s31OwDVwcOWdQgEraAhlz1X/XoE
	 80csxy10ivhorZQbSqwcGk+adHeN6pWr1NY2OdU/5EFsfpqNstdJ3debKJ7lNg9cIg6UU
	 4mB++x5ZLzWo3pO7Vt+Uj5nIe+2HGg5uiuGghwE0efmKEhJnwUwA2ah+Bh9DD+GyYwqxu
	 o93Zb/AkdrkZi0x43lhNv0o/Wuu7+39MolOGdY1Jg7f7QtephCCuYB1YS0arhSux8bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOAbtWV7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8E58606A325;
	Wed,  2 Dec 2026 04:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOAbtWV7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E26A1F00896;
	Wed,  2 Dec 2026 04:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186663;
	bh=SSUw51wJAqxPNN0cGR9KodqAkg/IE3tX5y6zgd6ZBCo=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=BOAbtWV7u8OGrDMgrtOQdRHx0Fe3e/qwtWOTIkVbW8qSvTGoR+BBza8TU4v1Dbv4J
	 8t9g1ZFEWm8MNU+v6jAln/m7Q6TcaYffNF/Dh8jMSOPPInmVO70L3STPHWjkduQwch
	 d/iFk0VQD8zODRXusTyagnNasVjhfgSdUJL+ojstcPQNGZ4F5YSvkFXObIbpiuWbj4
	 QLME7JqmeBtz9JnriihRAqzr74JLQwCYOw8cyX9BD8kN7ihLTwtWxLZVX2EjdDDFMG
	 Et/7qtO1AVv/UD/5xtrQC4wVZT7e3TNi3VSU0SsILQ2Kwlg8350ViCotVEokzDgwCM
	 AsFTG6P7k6Fbg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Juerg Haefliger <juerg.haefliger@canonical.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261013-mhi-add-hp-x72-v1-1-cf26405bf097@canonical.com>
References: <20261013-mhi-add-hp-x72-v1-1-cf26405bf097@canonical.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Add HP Snapdragon X72 5G
 modem support
Message-Id: <179618666111.208213.11453578590468664173.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:14:21 +0530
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


On Tue, 13 Oct 2026 17:29:38 +0200, Juerg Haefliger wrote:
> Add the PCI ID (103c:8e09) for the HP Snapdragon X72 5G MHI modem found
> in HP Snapdragon X laptops such as the HP EliteBook 6 G1q. The modem is
> based on the Qualcomm SDX72/SDX75 baseband and uses mhi_qcom_sdx75_info
> for controller and channel configuration.

Applied, thanks!

[1/1] bus: mhi: host: pci_generic: Add HP Snapdragon X72 5G modem support
      commit: 6cf323c9241f1ab9cd86154e676a3ff0cab4243a

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



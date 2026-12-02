Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186656;
	b=N+5ag6mSnCr2o/bpp526X6MdBKwq+FPCah7rZ2+FTsHWuuppK3D5d81tvpE0s0ga2KD0
	 sg5LX9ywH3F4AiNVwfL2lNHWqdiWF2sYgB8eRgj5VBcfo7hL2+sM7owMZiDKi9ogVP5Td
	 VLdKl3B04PJcohL1RytQyXK8URGjkUDd/KqxNGAge3+mcotnxb4OtKOmb1gaZmVuoq4O2
	 Mt0x8zIiRtE1HlpUOZT7njmIC95Xnkgn3R+goPHW+45gcWaxl1DGsgJxomOATcfsbvqtt
	 eaEXTLOKx5ZIOAUsHN1crIB6F00rcSBOTT1sp83Ngim8JxgNGId3+gY7O/kW1X4S3Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186656;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=apY02KDO0PLmbNfz5OWYhCfIcOh9v0yewzZnDQuHacU=;
	b=gtHSyzbk+FMorJHWwPLk17gM0vq2g26Ztl1wxggC/Ea4W0tGJ27O1T/960oDplpB4NUH
	 X3xrcTASazNjRVYjruyt+BUgFuFfNcP6vjXDwsxav7PV14TDNDxa50psKQmqAO+UzjhHd
	 YAbqwBMXOhJ7JPY2KkgjrEG7HCsqhis3vw/zxtEePtuZONMsRw3twdP5x31aKVsF5+/rx
	 RDpj/Dw2r9LAyhHJSD0HS2NMAJTlS0wljGz52RHFJ3a20WpJEA1sJceJL3UPox9gWmVQ1
	 e3YQ7343YiPoQtHkYVSAn9KSsxBz/ZkRrjiE+cAmOefOPyZ/kKxv0PhYdaxdLKo9wzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRN0KXxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F798606A31A;
	Wed,  2 Dec 2026 04:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRN0KXxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2421F0089F;
	Wed,  2 Dec 2026 04:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186656;
	bh=apY02KDO0PLmbNfz5OWYhCfIcOh9v0yewzZnDQuHacU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GRN0KXxAF6Xp3MoSTUK6Q/rJheCHgcvl+QhJTvh4oy7SUvWIThlYX+vjKHhlvKXio
	 h9vGnWoh74BcLJTuB6kJcn5rdnU0aZLkL0f/VeNLDmWh97EEWEqP5bLB2e+NBQvxm6
	 Nn2vCiy1tt4gT2aZuFsaVgtX7I+nIm3gzcTLMbZMmTUfzaD48svL70F45CZ937Bcuh
	 a6qNKlRttqKTOEY4gxX/FzRrhp5Ga+Ufvy9L8aO5ORcFjeZICgMDzbMJ2sYJVdEnZB
	 WAIqYUR5IKHFyF2l1DO6B6tYKxMb7jmPAHwMiDAzICELmZ53lIMbF3hc9yZE5UdIFP
	 jqlIlOlRWOImg==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Steve Meek <stevemeek82@gmail.com>
Cc: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
References: <20261013-rm500q-db-burst-v1-1-bb850d54e2c4@gmail.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Disable doorbell burst
 mode for Quectel RM500Q-AE
Message-Id: <179618665327.208173.15702555725129508455.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:14:13 +0530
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


On Tue, 13 Oct 2026 15:14:34 +0100, Steve Meek wrote:
> With burst mode enabled on the IP_HW0_MBIM hardware channels, the
> RM500Q-AE downlink stops under sustained multi-stream load. The MHI
> state stays M0 and uplink keeps working, but the downlink event ring
> stops interrupting, and after a while the MBIM control channel times
> out as well. Only a reboot recovers it.
> 
> At the stall, the last doorbell the host rang on channel 101 covered a
> single buffer. The host then refilled the ring without ringing again,
> as db_mode had been cleared, and the device never signalled doorbell
> mode again, so it never saw the new buffers. Writing the channel 101
> doorbell by hand with the current ring write pointer restores the
> downlink immediately.
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: pci_generic: Disable doorbell burst mode for Quectel RM500Q-AE
      commit: c466430c21f8f51adabd30c00963226dc094db3f

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



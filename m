Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144260;
	b=rCqp+INj39UkoGjl16q1cLVSaEVbdcRf5os13ay3X8/SaqwG5iaLiDJRmcKJRnNSQWyl
	 sV8J59TbXeknsMKW4JUrA00k0a4pH1PnLv0hU0tOKORpnPsy9ycWuKP+htzh4ZGldDgKl
	 GzZNBm3ya4pE94uM6ok63vasIO7ayGTEXjkpJ07WFHEWOnomYMsjRE+zuJ5RryD+znwKu
	 IX+Lr15RAkS2MO7sSQUKFOfIsAfQFD75MqzjxiUee7zJWMJmKW+r/xVOexpdiM3mU9Vvr
	 8WChla2/QRvNyVR67qjjs5YAGo1Emc99HNoIXvjoPpRmN9YUxhAMkxdh65WDTc8gFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144260;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zkgsKRjwypLVxqD7NUxGTAkps3eQIto3qoN+MwMFq7c=;
	b=c5x/elHTay/fFAw31KCuJR4K9il2uJt/CZ3YEvw+XEwCXkCb+H143t/L147O/UCJFxdT
	 PIL+KYIGa5tXTkqU1HmGQD/Xa4k1h/bmBZT34muzlzn5KRUailjYSmF1zU1oMouAONE9A
	 6T/wEubxdbfszq35NlsJPvy5Ltt1iUYIZllzil9LHZE6rcUhDaa2tpwuljFiK3PkoGKgr
	 bBFv9Tv1Q/7f8u/HdbQJ9o/Qv6M0k9P5OuAu4dVyp6Q8GGdadrJat0hho1jD1aGcY++A4
	 5pmdqA8kF5C34zCyYV9tLTMfylYpoANhD4Jkt86gjgkS50ytEj4gEXL67/X4O3YxH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TetM1Znq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433B6606A320;
	Tue,  1 Dec 2026 16:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TetM1Znq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E3F51F000C1;
	Tue,  1 Dec 2026 16:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144259;
	bh=zkgsKRjwypLVxqD7NUxGTAkps3eQIto3qoN+MwMFq7c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TetM1ZnqjPQFt7ljiNlR9O/JtpPo3Y7i6jpQp6MgQpNCOmJE7EGd5TwupvShlVbk/
	 iXClU/zGuG9im7TUQHoXmpRsfRrW4pfukc8+YuX4YSSaL+HT300JeGyBZUmlYQy+UG
	 2FX6FURPFOF6SddEQRpqtbjkOBB9icDgASxPyqvhCYVoUVJ38gzyX4X5OK7nztuQDk
	 f4URL4gaUWq3Amz3aFf+yQ1nrMdhsyhVlooF+py5nTAcZsofdwRSCL3cB26x+ZUvvd
	 2yA8tuxBVN4MnzvfBIVGiMTBW6pWHVCxAJY1oaa7zPdU4I81DpEBcHiZDbYCtFss/P
	 QsbHkssEGcmAA==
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
Subject: Re: [PATCH RFC] bus: mhi: host: pci_generic: Add MBIM-mode config
 for generic SDX65
From: Manivannan Sadhasivam <mani@kernel.org>
To: Haipeng Lin <jimmie.lin@gmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 daleyo@gmail.com
In-Reply-To: <20261011-mhi-sdx65-mbim-rfc-v1-1-8089b4d33d5b@gmail.com>
References: <20261011-mhi-sdx65-mbim-rfc-v1-1-8089b4d33d5b@gmail.com>
Date: Tue, 01 Dec 2026 22:27:33 +0530
Message-Id: <179614425365.121678.10359650275079684909.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4268;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=4olipC7wxLSeZKvCRsZ76MGJu3oK0tbcPOjiAlBujbU=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrDvyAeONb5JS4re6bOOYCGY7vNnVALEX5R0NHO
 9oZ+s4dzyqJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw78gAAKCRBVnxHm/pHO
 9VlRB/sE5dgz2AHg+CDwFB5dpPxb68awQb6x/UGzsoYeabImO2452qkG1RtEpY2V39d0dhiLYXJ
 mZYi4GpH1sojmuHgquMbhEoCEcxUbPLrQgd1fadSLRgViyJ34Gx1rpkhKS3YFOkqsjAZllz0xmg
 8bdrbBbGYPkkC+AOXrFmjEF9hHOvE26hrZPpRygXwor2lD0eio9T30Sl2qW1pMLcb3unYfviHIh
 dihRC/X0UXfJpomesM2f0XhalNMOTbxrrEFyvCRjERxS1nNwH0SvdSz+GYY/rNkQhFdDAVZOu0x
 v0iFnR4pnfW5lNQiRK6ltRSEapaBqa/tXg87rdXnfX/ZhQcd
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-10-11 22:35 -0400, Haipeng Lin wrote:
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
> This modem carries the generic subsystem ID, so we select an MBIM
> configuration by machine compatible instead. The channel layout is
> modem_qcom_v1 with data on IP_HW0_MBIM and without the QMI and IP_SW0
> channels. With the stock layout ModemManager spent about 45 s probing
> the silent QMI port and put the bearer on mhi_swip0 (IP_SW0);
> with this layout it does neither.
> The MRU is 32 KiB to match the modem's downlink aggregation size.
> 
> Tested on a Surface Pro 11 5G (Surface_Pro_with_5G_11th_Edition_2077,
> modem firmware 251216-DE-dc49bb9-00197) on a v7.2.8-based kernel:
> ModemManager registers the modem on wwan0mbim0, uses wwan0 for data and
> connects over 5G NR.
> 
> Assisted-by: claude-opus:5.5
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
> Hi Mani, maintainers,
> 
> I am sending this patch developed to support the Qualcomm SDX65 modem
> in the Surface Pro 5G (LCD, X1P-64-100 variant) for your consideration
> and comments.
> 
> I am sending this as an RFC because I am not sure how you would like
> the MBIM-mode configuration to be selected. The device exposes the
> modem with fully generic PCI IDs (17cb:0308, subsystem 17cb:0308) so
> we cannot tell it apart from QMI-mode SDX65 modules using
> PCI_DEVICE_SUB() entries.
> 
> This patch proposes to match the machine compatible. This is a smaller
> change without a new DT ABI but the PCI driver looking at the root
> compatible may be unusual, hence the RFC.
> 
> An alternative would be to describe the endpoint in DT (a pci17cb,308
> node under the root port) with a property naming the firmware mode or
> channel layout, similar to ath11k's qcom,calibration-variant, then read
> it from pdev->dev.of_node; this would describe the board instead of the
> machine but needs a new binding.
> 
> Additionally we could potentially reuse modem_foxconn_sdx55_config
> instead of adding a channel table, as the SC8280XP CRD entry does but I
> haven't tested that layout on this modem yet.
> 
> I would be happy to rework the patch based on your comments.
> 
> DTs for Surface Pro 11 LCD are in the process of being upstreamed
> separately and I've submitted patches to Dale Whinham's Surface Pro 11
> tree to enable pcie5 to enumerate the modem. This patch was
> functionally tested on top of that tree based on v7.2.8.
> 
> This patch is based on mhi-next and build-tested in arm64 and x86_64
> without CONFIG_OF. mhi-next adds DUN (32/33) to
> modem_qcom_v1_mhi_channels. I left DUN out of the MBIM table because
> I haven't tested it on this modem.
> 

We've seen similar issues with Quectel modems [1] [2] as the FW advertises
generic Qcom IDs but implement the vendor specific config. I'm curious which
OEM modem you've got on this machine.

But anyhow, since we started seeing these issues more often now and the OEMs are
not willing to update the firmware, I'm reluctantly willing to have one more
matching table for these weirdos. But that matching table should be based on
DMI, not devicetree. Since almost all laptops are supporting DMI, a DMI match
table would benefit both DT and ACPI host machines.

Please let me know if you can spin up a patch for that, otherwise I'll do it
myself.

- Mani

[1] https://lore.kernel.org/mhi/ywase3lkm5iimrzyin5grb3hr36zedsvzs3p2z6z2q6532g3cq@25ibqnpmanvo
[2] https://lore.kernel.org/mhi/20240708082132.GA5745@thinkpad


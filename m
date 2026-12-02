Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188231;
	b=KbM1vx67L3/B4Qus3HRi/wkZPaqUhVtCtCbD53ObhMVDchCxNM/LpZ+t9gv8uTd+AnZ7
	 xsoQ91BRI921mhmFQP77/Gtl/LDOM9LplTBduiCCRQb3qdGISB+cN76+6rktQ3K4MLZUx
	 O/14jPCs6gWOxMTbX83o/f1tbdNOMqPtmwbRzjelj/lhvNlWF08fiqGwW8giP/R8FtTxd
	 2fulY/cjmzqdvNNffI+YTNmnVfSnneS2Vg2KFracUY1y6wPhTzvGzQjQ07xj7LmAkXCq/
	 w2nMheXevGC0j+6uMOf6ukknhfr12qjwGTx4hIYRAID43RAkQHH2Jw0nh0g5QynTeyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188231;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Oqlf43n3Q2zerL5s4cIGHkS+kDCsGiv9Azd24tfl1i4=;
	b=PvN3Ns4EWdzQsBYi/zmvMi0GP7+BPVj9jM8L9Wndf0i75k422nqj43lVHuGu6dlt2r4L
	 tpaoeym8nKMsfMZlt3egKyoilVvu6TRPTfWKcgOtihphyuNU3a7F++uylTuvPxTwUVUNn
	 QG3bid4y3iK72N6cJGioD7eZn49k9gK7ToZ/1952dJo2con/yHIFh4sKthQ3OZvbmfpe4
	 DYsKlDwVoP354Z4hR2CurOFAMlfksoy3Xd0TEjo0GLnsEsslPxSAE800wxxGXseEvVyfG
	 qdY5Drj57WFn9HJf6HFvQEGzvz4DTnFeRs5/SkWcsh1+FEmZmL0hA6aXDCOYsjrbUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0c0AvXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3311606A31A;
	Wed,  2 Dec 2026 05:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0c0AvXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C2D1F00893;
	Wed,  2 Dec 2026 05:10:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796188230;
	bh=Oqlf43n3Q2zerL5s4cIGHkS+kDCsGiv9Azd24tfl1i4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Z0c0AvXZyTQG0b/BkQmk4UdKsmLgSxHWsQnrB6psUJEVrQRM2NgLfaSaFEPp3+Yrl
	 dcRlgnsUAD8uTe/fyzlPgTGGvZnnbiIr1DWxeu+RtRf6LNL+g3agvZzEDLh68Mh2iJ
	 NBA7PLMN1IgoI3sK574mo+zDNRtPFFYybWg1miCx6KR30wJGfAQeWf4o2vkA1PyFEv
	 K2RoPw4tjqY3Lx75nRp6J/Ob4j0MIVTfi1E1EFPbLPpSbGuXTsTcaI9nEZ+CsfbTYL
	 el2D9JlCFt+PjV42RC13DMEUrfubjA0gbDB3g25qvuK52JmaJ/pDpP3HzkQ3n0O0x3
	 0e2mbHUXO949Q==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 ayiluri.rashmi@oss.qualcomm.com
In-Reply-To: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
References: <20261201-mhi_remove_fix-v1-1-261efe960338@oss.qualcomm.com>
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Avoid graceful power down
 when device is disconnected
Message-Id: <179618822831.216036.12395698009358246445.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:40:28 +0530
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


On Tue, 01 Dec 2026 16:57:46 +0530, Krishna Chaitanya Chundru wrote:
> When PCIe hotplug is enabled and the link goes down or the device is
> disconnected, the hotplug driver removes the MHI PCI device. During
> remove, MHI currently performs a graceful power down, which involves
> accessing MHI registers. If the PCIe link is already down, these MMIO
> accesses trigger AER completion timeout errors and flood dmesg.
> 
> Avoid this by performing a non‑graceful MHI power down when the PCI
> device is marked as disconnected. This prevents MHI BAR accesses after
> link loss and avoids spurious AER errors during device removal, while
> preserving the existing graceful shutdown path for normal remove
> scenarios.
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: pci_generic: Avoid graceful power down when device is disconnected
      commit: c1d8ed37bf1b82c83c10a390890609e1165bdca4

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



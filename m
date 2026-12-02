Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186958;
	b=4yjCjtC/Z6GZV6RRucd6r7RMfBFuox9jziyqzgRLpmAyGwEmF9PBq+cIiZDvoMZqyCK0
	 QMOVPsqYo+sU+CJ8creMR7mDea3J+fnYmk2PKz0Nyl/CF36XmnBXda0n3CXO8kvMZd1l2
	 yYeKo5a3GiXfSvoexB0gXpgQAtbdHFkjTFUsAmnkUrWq5k9Wt2WZy241/Kj/PW9XSVOgQ
	 NcaPCALutZFzA6m7LJsrt4D4SO/IP1I+g57aHLjC6ojZrh/zU5IsY7JHfXRGIh0hBY8FS
	 RvGFOd7dgcsUxbweCAxfklG5hR3RVIBFtjaVRS2a/FMmfm94W/+4+JQTJMuGQx+lbRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186958;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pHnfkxOPzY1u/hrQQr/efzkqNw/LtMaK6XvpkUFhj7Y=;
	b=oAZmky8KSkEqj+MoMfmYZgcMNYHHf58+81GEQhdyaVg46OoeNH57yMDascwXgzc+M+yf
	 +/1I4thsEoRFXz7Xqd42+SFiP/qgaGb3gqG1iUHXPn/LQMsbCFiYJoXR5qjFsDvp4VhZ+
	 s18S55M55JY6Y/+SFftowZHrzxfW+n51MEAJJDPCv+r2zbDlMydfNbkre8dzyh4u9otTD
	 C/AHv1vffJsXWOQjYyYgwrCmrmLYteoRcWUl/iA6LONIkf9PHXbTrNz00/67efWYNYbcN
	 4ltb5ad5TCcS1/o39ylEL8RS91ju730mPF2CHqNr2HT/qGvXA6fftX/J+qqqGShXL7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFWvQwhB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C48606A31A;
	Wed,  2 Dec 2026 04:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFWvQwhB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1C71F000C1;
	Wed,  2 Dec 2026 04:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186957;
	bh=pHnfkxOPzY1u/hrQQr/efzkqNw/LtMaK6XvpkUFhj7Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=jFWvQwhBXsiklQq05jTKcFO8qNFmeMkKyxx6lC0HK0nLxExb5douTgOcwzrt/XpOY
	 GaQtx71mChCZaTnD2M4dzdSo8yOGR6NtU+1w0d6Uzm5b2HellDoAp0JDvGEtNrudX1
	 tlcAn+S9qoBgGOOj5UGXOIU1/Mp8cZ6zz9pbyhoQ18tUOEHiJ4+jSnUPXn30FkK6MQ
	 5UbS+lGjvyc/V7wizckP3t8TRujzcabfDMJ8WZjWos/8gFqO2JR5Xl/0gW0hGh9HzN
	 ZsrSdAtuHxd/owQxs4lu2TdmNTxJ/4/tKKh7FNvRK0uumdcvki6TGXFcV7/uHG+qcx
	 v5+T8mpAMc+MA==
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
Subject: Re: [PATCH v7 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
From: Manivannan Sadhasivam <mani@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Wanquan Zhong <zwq2226404116@163.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>
In-Reply-To: <CAFEp6-3qmEu7CToPu6A9=DeVRSfTF0qmw2Ki+CYmJ4gvpzOVWw@mail.gmail.com>
References: <cover.1794905977.git.zwq2226404116@163.com>
 <7a9617af129fac54b3a2575e39a006c57854142e.1794905977.git.zwq2226404116@163.com>
 <CAFEp6-3qmEu7CToPu6A9=DeVRSfTF0qmw2Ki+CYmJ4gvpzOVWw@mail.gmail.com>
Date: Wed, 02 Dec 2026 10:19:09 +0530
Message-Id: <179618694970.121678.6815168532691027919.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5449;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Zb9vU1r0D5JsCfkiFPRutCLjpo0YqkZgasE1y27+fSc=;
 b=owGbwMvMwMUYOl/w2b+J574ynlZLYsjmX+zx0Nsl4nO236ymldozGGa+vpX5wUJ3sqBpyHEzl
 bj2Xf7NnYzGLAyMXAyyYoos6UudtRo9Tt9YEqE+HWYQKxPIFAYuTgGYyNQGDoZJ2S8rlE5WzzQ2
 +rA7+tKDV/cXlZ4WnhfOHG1k194yv3WPl6zWEfZ1q389rt/Nrp+dobbziLpSQkb6tj7J3DjJGw4
 ujf+9dRwfGGzzzQywu9PyVKVien0Gd3HDMuNj6ux12c5fL/a1hM8IMlhV+caTreOw78n5dxYsFX
 DJT4/lsnaZZP42MLl29hbOvEzd87WzFVwtleoPW5T++qFTz6ny5e4+y4/vQ8Nqf1++WZCt3cGQt
 /dF5FHpDL77W5M+HOr0TEz4k+AksqLtws5Tgu2/mwXyQ89tL483uFDzksXp6R6HrfHzo7bu9tbO
 cmW9/PXqRe/sy94hF6sajHjSJFTat9949Cr5xunCoylNAA==
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-17 14:03 +0100, Loic Poulain wrote:
> On Tue, Nov 17, 2026 at 10:14 AM Wanquan Zhong <zwq2226404116@163.com> wrote:
> >
> > Add MHI PCIe device configuration for Rolling Wireless modules:
> >
> > - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
> >   NMEA and IP_HW0
> > - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> > - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
> >
> > Register PCI_DEVICE_SUB entries per chipset:
> >
> > - RW135R-GL on QCOM 0x011a (sdx35): sub-vendor 0x2099, sub-device
> >   0x1300/0x1301
> > - RW151 on QCOM 0x0309 (sdx75): sub-vendor 0x2099, sub-device
> >   0x1500/0x1501/0x1502; HP OEM sub-vendor 0x103c, sub-device
> >   0x8fb8/0x8fb4
> >
> > Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
> > qcom/sdx75/rolling/.
> >
> > Tested suspend-to-RAM (mem) on Rolling RW135R-GL and RW151 hardware: MHI
> > resumes cleanly and MBIM/wwan function after wake. Hibernate (disk) could
> > not be tested on this platform (/sys/power/state lacks "disk", ENODEV).
> >
> > Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
> > suspend-to-RAM)
> > Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
> > suspend-to-RAM)
> >
> > Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> > ---
> > Changes in v7:
> > - Standalone series on mhi-next (v6 not merged); includes full v6 content
> > - Add mhi_rolling_rw151_sp_* for 2099:1502 (QMI instead of MBIM)
> >
> > Changes in v6:
> > - Full RW135R/RW151 channel config and PCI IDs; no_m3 dropped; MBIM ring 32
> >
> >  drivers/bus/mhi/host/pci_generic.c | 152 +++++++++++++++++++++++++++++
> >  1 file changed, 152 insertions(+)
> >
> > diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
> > index b636e2c23b4d..ce9a1205c2e9 100644
> > --- a/drivers/bus/mhi/host/pci_generic.c
> > +++ b/drivers/bus/mhi/host/pci_generic.c
> > @@ -948,6 +948,137 @@ static const struct mhi_pci_dev_info mhi_netprisma_fcun69_info = {
> >         .sideband_wake = true,
> >  };
> >
> > +static const struct mhi_channel_config mhi_rolling_rw135r_channels[] = {
> > +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> > +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> > +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> > +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> > +};
> > +
> > +static struct mhi_event_config mhi_rolling_rw135r_events[] = {
> > +       MHI_EVENT_CONFIG_CTRL(0, 128),
> > +       MHI_EVENT_CONFIG_DATA(1, 128),
> > +       MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> > +       MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> > +};
> > +
> > +static const struct mhi_controller_config modem_rolling_rw135r_config = {
> > +       .max_channels = 128,
> > +       .timeout_ms = 8000,
> > +       .num_channels = ARRAY_SIZE(mhi_rolling_rw135r_channels),
> > +       .ch_cfg = mhi_rolling_rw135r_channels,
> > +       .num_events = ARRAY_SIZE(mhi_rolling_rw135r_events),
> > +       .event_cfg = mhi_rolling_rw135r_events,
> > +};
> > +
> > +static const struct mhi_pci_dev_info mhi_rolling_rw135r_info = {
> > +       .name = "rolling-rw135r",
> > +       .edl = "qcom/sdx35/rolling/prog_firehose_ddr.elf",
> > +       .config = &modem_rolling_rw135r_config,
> > +       .bar_num = MHI_PCI_DEFAULT_BAR_NUM,
> > +       .dma_data_width = 32,
> > +       .mru_default = 32768,
> > +       .sideband_wake = false,
> > +       .edl_trigger = true,
> > +};
> > +
> > +static const struct mhi_channel_config mhi_rolling_rw151_channels[] = {
> > +       MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> > +       MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> > +       MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> > +       MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> > +       MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> > +       MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> > +};
> 
> mhi_rolling_rw135r_channels[] and mhi_rolling_rw151_channels[] are
> identical? why duplicating them? same for event configs.
> 

Fair question. Please fix it up and send next version.

- Mani



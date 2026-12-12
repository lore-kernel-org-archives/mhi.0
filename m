Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047667;
	b=tDF04mgWadACtDBTvd2dIoOansgVhwuG3JzOiybMJOq8MDbGI4JqUbNixkU4kVhfmTK9
	 28KMxLGfCeeZVHVJZyjFusRP53U3NszfkvDkzOtYtRX0zJVA+u2+Hx4WyzmxveGC4GeVg
	 1+81XEq0wQ+YWkLLk9Yksx2GJ7BRgxlL6ENAd1CnQ0gktcPx9WrNjDb3icEICSJtdRHfs
	 YlL9cU/qpO6s1/TIBx20Nfoio8I9f+Do4NaAzMi2aN6wHrFeuED4XUovPyrGLF+fBc6dG
	 fX0v6me1v8ERFHiUnqe1WzEQiErlLOS672ond/67MkkH+893Fo6PHqY8RUDPJaBp+qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047667;
	h=Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:
	 From:To:Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tTkiCuBuRQdn7bKzCzc+pLZD9K4yySlJeSVmcoinI3c=;
	b=fUJ4UZ7gNWc4NHftTYz1HGJMiMl0sl6taVAqluXzRm2RXU7x8488yu4y4B+r0RKnpboy
	 bQlQZw3DlUD+ybxvpQsuB9LFEJUCMC8mxsIkiGXnnUttxzFO9GfPgAB36kWSVybjE+gWo
	 80EDkrjBAvt4iB6sQ0tGZv7jsrvQNkUZNW/xe7GofPjhR0LIpsBTSOHZzNrIQB/CAy4hb
	 fmuc6S4ghBnDDsSLxBwvJVgIKbiGOJqwwMB1nzzXlqxiS+6RiCkQbLi/70V5wmRKEUVSO
	 8xFnu0UGTWYhiHMvHKsCOZbeKkMC6TaSA9EzZGtBslZzJ6AuHHtVu040yQYP1kAR1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683F1606A31A;
	Sat, 12 Dec 2026 03:54:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91191F01562;
	Sat, 12 Dec 2026 03:54:19 +0000 (UTC)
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
Subject: Re: [PATCH v9 1/2] bus: mhi: pci_generic: add Rolling Wireless
 RW135R-GL and RW151 support
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Wanquan Zhong <zwq2226404116@163.com>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 netdev@vger.kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
 Jeff Hugo <jeff.hugo@oss.qualcomm.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>
In-Reply-To: <a76e20e604d3a1078083b10659089bf988ed6576.1796868087.git.zwq2226404116@163.com>
References: <cover.1796868087.git.zwq2226404116@163.com>
 <a76e20e604d3a1078083b10659089bf988ed6576.1796868087.git.zwq2226404116@163.com>
Date: Sat, 12 Dec 2026 09:24:08 +0530
Message-Id: <179704764848.3231.3739526086539040596.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7321;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=5hamGrnUMDunm01ZZ/QX+aDmCdlkosEEp1S45ijqCJc=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrHMVq+Nga1JYCmSiBK74DbwIlv6SdOkoMyuAWy
 p5qT63bE+uJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxzFagAKCRBVnxHm/pHO
 9cUTB/9VjZC/fmkRd/aFHiqFJ8lf/Zsm0wLyglEVEOWfRhOtbg87BbWuCK7OjO8hlRG63CFGj7P
 L7NqCJOmLBe9RqbGVhbpw9+eCEjqIffeQCFljNC5ppXO22Nmv4NYhCEJd++qtv17P6C2HP71mSy
 Jn3nPHTWBnGhmOazq5SVm2Azq4iQF3R6lO5xyffG8V7EAngNrd6liL29IU3dFON9KqHslt95Cqx
 pl0vefRSIQVUVuU5gGuMaR5uBMa1WxrGw/00gHHuV9UTZHWcs0N+x9iBVtkPbrDDydJuiJ29bXB
 xQzffF0lmiPvhMUEIp1o2SY0Flk9v++x5vj1Be68KpCPCSZl
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-12-10 10:03 +0800, Wanquan Zhong wrote:
> Add MHI PCIe device configuration for Rolling Wireless modules:
> 
> - RW135R-GL (Qualcomm sdx35): SAHARA, DIAG, MBIM, DUN, FIREHOSE, ADB,
>   NMEA and IP_HW0
> - RW151 (Qualcomm sdx75): MBIM-based config for most SKUs
> - RW151 SP (2099:1502): QMI on channels 14/15 instead of MBIM
> 
> Share one channel and event table for RW135R-GL and RW151 MBIM SKUs.
> Keep a separate channel and event config for the SP variant so future
> SP-only tuning does not affect other Rolling modules.
> 

Do not worry about future variant now. As of now, you've just duplicated both
the tables.

> Register PCI_DEVICE_SUB entries on QCOM 0x011a (sdx35) and 0x0309 (sdx75):
> Rolling sub-vendor 0x2099 with PCI_ANY_ID sub-device where MHI layout is
> shared; explicit 1502 before the wildcard; HP OEM sub-vendor 0x103c,
> sub-devices 0x8fb8 and 0x8fb4.
> 
> Add PCI_VENDOR_ID_ROLLING_WIRELESS to pci_ids.h for the official PCI
> subsystem vendor ID; pci_generic uses numeric 0x2099 in the ID table.
> 

You should not add the vendor ID definition unless it is used by multiple
drivers. So for now, just add it in pci_generic.c itself as like other vendor
IDs.

> Use Rolling-specific EDL firmware paths under qcom/sdx35/rolling/ and
> qcom/sdx75/rolling/.
> 
> Tested-on: Rolling RW135R-GL hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
> Tested-on: Rolling RW151 hardware (MHI probe, MBIM, DIAG, ADB,
> suspend-to-RAM)
> 

Tested-on is not a valid tag. Just use plain text.

> Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
> ---
>  drivers/bus/mhi/host/pci_generic.c | 129 +++++++++++++++++++++++++++++
>  include/linux/pci_ids.h            |   2 +
>  2 files changed, 131 insertions(+)
> 
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
> index b636e2c23b4d..a99bff013b5c 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -948,6 +948,121 @@ static const struct mhi_pci_dev_info mhi_netprisma_fcun69_info = {
>  	.sideband_wake = true,
>  };
>  
> +static const struct mhi_channel_config mhi_rolling_generic_channels[] = {
> +	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +	MHI_CHANNEL_CONFIG_UL(12, "MBIM", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(13, "MBIM", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +static struct mhi_event_config mhi_rolling_generic_events[] = {
> +	MHI_EVENT_CONFIG_CTRL(0, 128),
> +	MHI_EVENT_CONFIG_DATA(1, 128),
> +	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw135r_config = {
> +	.max_channels = 128,
> +	.timeout_ms = 8000,
> +	.num_channels = ARRAY_SIZE(mhi_rolling_generic_channels),
> +	.ch_cfg = mhi_rolling_generic_channels,
> +	.num_events = ARRAY_SIZE(mhi_rolling_generic_events),
> +	.event_cfg = mhi_rolling_generic_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw135r_info = {
> +	.name = "rolling-rw135r",
> +	.edl = "qcom/sdx35/rolling/prog_firehose_ddr.elf",
> +	.config = &modem_rolling_rw135r_config,
> +	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
> +	.dma_data_width = 32,
> +	.mru_default = 32768,
> +	.sideband_wake = false,
> +	.edl_trigger = true,
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw151_config = {
> +	.max_channels = 128,
> +	.timeout_ms = 8000,
> +	.num_channels = ARRAY_SIZE(mhi_rolling_generic_channels),
> +	.ch_cfg = mhi_rolling_generic_channels,
> +	.num_events = ARRAY_SIZE(mhi_rolling_generic_events),
> +	.event_cfg = mhi_rolling_generic_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_info = {
> +	.name = "rolling-rw151",
> +	.edl = "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +	.config = &modem_rolling_rw151_config,
> +	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
> +	.dma_data_width = 32,
> +	.mru_default = 32768,
> +	.sideband_wake = false,
> +	.edl_trigger = true,
> +};
> +
> +static const struct mhi_channel_config mhi_rolling_rw151_sp_channels[] = {
> +	MHI_CHANNEL_CONFIG_UL_SBL(2, "SAHARA", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL_SBL(3, "SAHARA", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(4, "DIAG", 64, 1),
> +	MHI_CHANNEL_CONFIG_DL(5, "DIAG", 64, 1),
> +	MHI_CHANNEL_CONFIG_UL(14, "QMI", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(15, "QMI", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(32, "DUN", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(33, "DUN", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL_FP(34, "FIREHOSE", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL_FP(35, "FIREHOSE", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(36, "ADB", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(37, "ADB", 32, 0),
> +	MHI_CHANNEL_CONFIG_UL(60, "NMEA", 32, 0),
> +	MHI_CHANNEL_CONFIG_DL(61, "NMEA", 32, 0),
> +	MHI_CHANNEL_CONFIG_HW_UL(100, "IP_HW0", 128, 2),
> +	MHI_CHANNEL_CONFIG_HW_DL(101, "IP_HW0", 128, 3),
> +};
> +
> +/* SP (2099:1502): same as generic today; kept separate so SP-only tuning
> + * does not affect MBIM SKUs sharing mhi_rolling_generic_events.
> + */
> +static struct mhi_event_config mhi_rolling_rw151_sp_events[] = {
> +	MHI_EVENT_CONFIG_CTRL(0, 128),
> +	MHI_EVENT_CONFIG_DATA(1, 128),
> +	MHI_EVENT_CONFIG_HW_DATA(2, 1024, 100),
> +	MHI_EVENT_CONFIG_HW_DATA(3, 2048, 101),
> +};
> +
> +static const struct mhi_controller_config modem_rolling_rw151_sp_config = {
> +	.max_channels = 128,
> +	.timeout_ms = 8000,
> +	.num_channels = ARRAY_SIZE(mhi_rolling_rw151_sp_channels),
> +	.ch_cfg = mhi_rolling_rw151_sp_channels,
> +	.num_events = ARRAY_SIZE(mhi_rolling_rw151_sp_events),
> +	.event_cfg = mhi_rolling_rw151_sp_events,
> +};
> +
> +static const struct mhi_pci_dev_info mhi_rolling_rw151_sp_info = {
> +	.name = "rolling-rw151",
> +	.edl = "qcom/sdx75/rolling/prog_firehose_lite.elf",
> +	.config = &modem_rolling_rw151_sp_config,
> +	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
> +	.dma_data_width = 32,
> +	.mru_default = 32768,
> +	.sideband_wake = false,
> +	.edl_trigger = true,
> +};
> +
>  /* Keep the list sorted based on the PID. New VID should be added as the last entry */
>  static const struct pci_device_id mhi_pci_id_table[] = {
>  	{PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
> @@ -961,6 +1076,9 @@ static const struct pci_device_id mhi_pci_id_table[] = {
>  	/* Telit FE912C04 (sdx35) */
>  	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x1c5d, 0x2045),
>  		.driver_data = (kernel_ulong_t) &mhi_telit_fe912c04_info },
> +	/* Rolling RW135R-GL (sdx35) */
> +	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x011a, 0x2099, PCI_ANY_ID),

Why are you matching against all sub-Device IDs? Just use explicit IDs.

- Mani



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798716338;
	b=INEvXu+rTndL9+6A6rFh32Uq6QuBWG81dcPtREq7g9kvxmi6EOREQbCF+MpSgJhTv3bY
	 4M5W4mbuDujkP2c6F4etp7n2lKLhk/diMdhCXxB2/NRSBTztenVV7Vqcd3z9B++wtE+ya
	 N1pQ5r9SGaaaYZO+lSmq3FuLHwaMyKtFxFpByoDAuCaiiNyUsgDmhfPELfs0AAkFBOowg
	 hEa9bzIT3x4Fc9g6mHzExhWQvtL8NjT6AztsCWACSEcgQUbtNxvRDYnkxdtdX6BMTe0oJ
	 RMs6HfpVuhUuOvECBjNrtfZvvEUm/XAcsqx52p2NUlkFrK7wNITyZJrRDNpcABVAMQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716338;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Ai5aEZd82eBcMAmbOcL4GRZv7o/r+WMHxl9+X02JFtE=;
	b=OH6jvnMa4AzODvqUyFsFGUXZvepsQJzU//UPvh3kxpyhzFx1GlxX/GYYxeLkZ9rdqpOL
	 i4fEnJ67lsMG80KtTpnKdEiC0FnnGdkMoBahFKLnh62Yjq45wN+eJHdlDJRpgzozA21NE
	 ZgjBaQhh0E8FUy8o0kndYcE4N0L32Elcnlv6Cg44vj0qP5rpnPVQGAo4kPE13eOqA+wFG
	 hnylb6HGWqfAK9PwhKdItbLudkWNhngLu6bDHgh3fjOWhHaEUHLduqLEizaSbAKJzNGM+
	 Gox7WWvfiPcWixrX8VXqktosiGw1U3513Tez1oyYKYukOYMQKkdXCJt1dMtsPI1YeSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DPmNv4IS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012012.outbound.protection.outlook.com [52.103.14.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF91606A6A3
	for <mhi@lists.linux.dev>; Thu, 31 Dec 2026 11:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF91606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=DPmNv4IS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FrIe9i4uLA4Zu9NMUXxU4Qr3Ou6Sqt6rsDZDI3K5j7tM78++Zlx7zYqFnsO9hCT921fdqWMdtDh6f1iaKobUHV1+aj90gogxXyL5JJGsdfJ63yW7/wzSVrwbdRE6BwjifgTZMNtR9W8lu9FYF6BNNv2XOonXkpQMVsSGrZmqEpPTvmCnRlvgh2Wjg1l0v7H0INaq9E9qfMARMX4D37me6oky0oWocQPEPfP7Bx6bJ4VVl7j9wnCLqTOligg5QDLBmmfdcv12jeqUnQpa24YXjLqwDI9QdFwV0Hdeuejk7yEtVc/odJMnM/YJ8qLCLU6BhCVZkIhXBTIoMGz9R1ccDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ai5aEZd82eBcMAmbOcL4GRZv7o/r+WMHxl9+X02JFtE=;
 b=pTeYNPl7hGedVKH+xmIDvSLDNR0RiDDrPqxZm1M28VqSgl0GbqEhAtMcbdMCrx4wOHxEW9Ai7lgzB5KY4WDnL4MRJ5o2UiISngEYxl7Q+wNzlO9I1mTPWVp0KQ87XbQXqXdkCy7UNb5buBjjPSI7AvEPHrtT551Z7yKGzGuLt2B6smLqKhtBbq6et5Mjw8H+EmUc/irhglLAeotXTHwNDQmRVg9QxqxauQTzyxG8mYh/n9STDscH3Nah7+j9CN+LObTnlKYm5Q0qXwKZZauScSDjFqtD4jxjRJKI3ecJ6Zk6pMGyVrIUPqzU6uu0cefSB69ykzk0GV9cTUXm/6dgqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ai5aEZd82eBcMAmbOcL4GRZv7o/r+WMHxl9+X02JFtE=;
 b=DPmNv4ISgvoM3QEPxmRSUlwgWzFjRGsAj2zLYIDxVzOpqyRvmwO1Y6SZ0btueqN7VAGr7Vicz3nutodo9fxYRBfIjuQ4qkcyBOviTzOgGmj+Jp9jNgr8eY1xhpF+KIGMkozyHsUrl+XpmvZqRz9RQD2wyobOhIiWfvTC9Ebre6//5x02Q5LQPzsT03r3WxiQ7PB34IVXwsk4NoMjrpsP9MDpDJwOBqGKUQyx8AF0qMLHskDKOO9cqbRC6Byftr/2Sbr+bcGoJjKeYI38WCdJzK9w1VGqi+nc4hZbabf0S85lH8MqcbftJ7HtP+VqaT5W3hcC7Mwof2lIDqxSNVp5lA==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by PH0PR22MB3126.namprd22.prod.outlook.com (2603:10b6:510:144::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:25:33 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:25:33 +0000
From: Bai Yunquan <liaic@outlook.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] bus: mhi: host: pci_generic: Add OPPO CKB01 SDX55 support
Date: Thu, 31 Dec 2026 19:25:05 +0800
Message-ID:
 <BL4PR22MB5958168FF58152589D7EE301B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR01CA0194.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::22) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231112507.573161-3-liaic@outlook.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL4PR22MB5958:EE_|PH0PR22MB3126:EE_
X-MS-Office365-Filtering-Correlation-Id: c02655aa-4c25-4e6d-681f-08df6730c8c8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|51005399006|261223233016899003|5072599009|15080799012|24021099003|25031999004|12121999013|23021999003|16051099003|41001999006|2604032031799003|25010399006|260925184616899003|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?lhhd7yB50yXDt5ELpv5lkiUtepEaPWph2N0HM6lIjqZ7UAqWBadQ0/9V06qL?=
 =?us-ascii?Q?G35HOeLLCXpRwSCQVbn+31sMbmpTHBRZNNGL6bMkidwrn50t4UdF9MYWqqY5?=
 =?us-ascii?Q?Y+UkrXwazicgSRXJv/5amFECxPj48K10T2kLjHTGVLfqDSpaAcaN4zIRobBc?=
 =?us-ascii?Q?hLNk9+jYNnIffoxNrzcK+7+Xh3b3t9oHB6DFBTa2ADNKVZVXWoGiaMMWU9UN?=
 =?us-ascii?Q?0jtBb+41+OpxsK9eau+jWZSIXH0VjG5y1YOuvY+mx34nvuLCyiaQg+xLq6bf?=
 =?us-ascii?Q?ZXa4U5Wghd0ypvpl/y4SSilUMd5cW/2z4jRuP1w6JaZ1fagfs/InRBXf5JWN?=
 =?us-ascii?Q?BcZmmfww2K2B2P4wbv3su4z1nahpXNfdgG3tVuXEd9Nis6WTNhW0gMErV+x7?=
 =?us-ascii?Q?zPyy5QCizq0wyY8TUbZTaFofCjgBZCWZIwECqQfr8zWRti1KBKFqeP/8nKpI?=
 =?us-ascii?Q?+6QzlUBdLQxZsOiXTKeCkWq8Y03Z8OqqMTUEt39toTWxo5WMpa14/Eio/g96?=
 =?us-ascii?Q?3qKkrMLf9QMThYYCOX4l6mYsOuhfnteA9OlycvR963QEwZ2ENnE4Nf9rDQDN?=
 =?us-ascii?Q?fKLV5gT3xpVkcLM3PTQOGHLP4Q5SUfBIGQT7hK9ScCvfJlMge4ZLoF6XKuRh?=
 =?us-ascii?Q?gqBSBg7BerNACVIlVQswlu8nRFkRzWcNTOkLubCmVHi0LHpr9UeJSpBQDSBE?=
 =?us-ascii?Q?nPf68TpWxzltvyasbvZAvXVK9hv9XZ4yofkbqRYF2EacU8ptH6cxdMvr130q?=
 =?us-ascii?Q?BZ43AFQ7sHhlx6PqISuVC9Z3MknJya9YhASvoW2sRbn+JgL2ECyTL0JfKcjv?=
 =?us-ascii?Q?WCeDFlHcZa11X1rbtOQtXQvlOlSDL9BzQdZiL6s2ovXvfpLzVCC3N0Le83ly?=
 =?us-ascii?Q?otMnOkF20IYJ2uqKtX8h+eF/IBul66REDj4zWa4wtg05g9cgMS7GXo87KAYr?=
 =?us-ascii?Q?GWwIhmYGp8sbzpehonrrwSjSd8cPRC4/B7OhEJKzcc4ZYy39LW2rCXy8kfKR?=
 =?us-ascii?Q?/zSuE8RMQB/iJQrLpL57aNtgZdhoosMS2nRvc138Bdfgqc+wUH+7Kod3MzSi?=
 =?us-ascii?Q?+QYPMHtnjaeXq8xYbctFqsbcbbc5yx8hXOgHuMtMRfXRR785S6c=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yHhtvnSNkldnVFH97AEOA6MUaZVeH42JsA4I/mlYSakXYsSDcZxyM8AMT+WS?=
 =?us-ascii?Q?qQwo91+JM7IZQPTQeDt91AWBxwlsb4zjUtp8An+ic6CevkYUywg0s53lXzU6?=
 =?us-ascii?Q?DYqD1T+UTvUvDRYdVPnCF19oa4yHHqHDz4bDLRdeHFWbgG7jkWmgkTAIApcq?=
 =?us-ascii?Q?NZEhVdG0soSfsuHQSMS+/mU0rTAEoWadDWF2oB4ug8DvccDVkgn2T/XCWDJ+?=
 =?us-ascii?Q?u1XgyqgZO7ylXfbVuvVlOR1WHNwvXCS60fNIkxkIwQNfkN132uIovGuKc6pW?=
 =?us-ascii?Q?BhjWIUjb/HjTxIaQTjpWunAD4V9xVXGIHqG56ePmZt/eYNCElNvC3i0c9jm6?=
 =?us-ascii?Q?0BDC6PFw0Ya4cvZzte0Sb1bsxfTBNwGzcw+bEhNE/IVIwLstO5IybSnZ+atK?=
 =?us-ascii?Q?/J5rRYeMmwqhc8FCRouW45adQBV6y1WoJrkNo6Bnzz6rQ/kG1EnloDER39kK?=
 =?us-ascii?Q?t0iMsfFqcybDYcVZ6OWW4Y0t+VUcHb8yz7X9NbyPh4uayiFN29or6Y1FEEkb?=
 =?us-ascii?Q?lwTHjckaJexkdJaRQjjKJa3HLbUTo0uJxfqKhuUXmNaKzAefXvfnmzLnDyp3?=
 =?us-ascii?Q?KeEWLS7S5Pyu1sndi1HEOpIJSJUX85c2q1xb9kcVxLXkeHUl0g1Jo09WgiFK?=
 =?us-ascii?Q?i3Exe0GjdRECj1D8WRQNFHie9L6xuRVqRsrGUOtOiReikPIaPa75ucnmFFqf?=
 =?us-ascii?Q?vPjGj2N2b/VhBFVJomnHCfh5U7CSnELxE7/qdDIz75Bl4GRHMsOP3bggQvCc?=
 =?us-ascii?Q?sR/MKIEuc11azL8B7RQh+853yb3FrPUjV7iF2bQJXrFmeirZPjboA1LzgoTZ?=
 =?us-ascii?Q?c+FQqs0sVzC44t+fbU174RbIdgVkg6LpFMVMl1DHulKwn8R1O4hrUX45WAha?=
 =?us-ascii?Q?6HMHOWCU9zF3HwDlUKZQU8pCFah5XLE+5hFFdByJ2aglqmzFwaYRkZ+Q2oDV?=
 =?us-ascii?Q?5DXJ5L3TiAskdIY2l2QyatjV9k2l7fN7sA7SOR1q02mO5me8UluQY1CooJOf?=
 =?us-ascii?Q?49ckAUoIGLc4Tu2yCVdm9NIS+jNvM3Co73+xfc9Wy//c5dSNIZDto1yRBSFN?=
 =?us-ascii?Q?oprt1Fqzr2I+mQ1BjKmkBZlUwtdgYOh6v1gb5qx6WO4vrdxwXrvF1GllhMWo?=
 =?us-ascii?Q?GK8Mq9pnN6lU44h+t2QLhoiWkyhpbTp+nX4uiId+WsoAIjbllsbo4twHvlZj?=
 =?us-ascii?Q?BQEK4bPqLXpVXcAKZQ2no6pxbGYOUXcgxrCoCsoZmJT8QM+8tZftbJ/0HxlM?=
 =?us-ascii?Q?XOYLExPYotnXtFf+7S0Jdiy9Bc9mMvM8EJMTPNWk+wnVhsVyxXySfjzMqIZh?=
 =?us-ascii?Q?JOFjDCmMoUMWih5k5LwJu8UpWqJqeXuQtPj1KxdN1k1Sx48eKX/IG2JkkQ8E?=
 =?us-ascii?Q?9A4f5IKWflrgXz8kGJXaG+bou4ltLqHxZlE8I4VliHzV9ia1Nweu3Z0igjAq?=
 =?us-ascii?Q?wQ62Qk3gVDA=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c02655aa-4c25-4e6d-681f-08df6730c8c8
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:25:33.7187
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR22MB3126

The OPPO CKB01 pairs an IPQ8072A with a soldered SDX55 that boots from its
own NAND. Its PCI and subsystem IDs select the Foxconn SDX55
configuration, which lacks the QMI and IP_SW0 channels used by this board.
Match the machine compatible and both PCI ID pairs to select the existing
six-ring Qualcomm configuration.

In mhi_pci_id_table[], 17cb:0306 with subsystem 17cb:010c matches
mhi_foxconn_sdx55_info ahead of the generic 0x0306 entry
(mhi_qcom_sdx55_info). Reuse struct mhi_pci_dev_override with a generic
mhi_pci_of_overrides[] table via mhi_pci_get_dev_info(), checking DMI+PCI
overrides first, then OF+PCI overrides, and falling back to the PCI ID
table entry so non-CKB01 systems remain unaffected.

Configure the CKB01 profile with modem_qcom_v2_mhiv_config,
mru_default = 16384 (matching the board's 16 KiB QMAPv5 aggregation
ceiling and 8192-byte IP_SW0 MTU on this 512 MiB CPE), no_m3 = true, and
platform_managed_recovery = true. Unlike mhi_qcom_sdx55_info, the CKB01
modem boots directly into AMSS from its own NAND and supervises the host
over IP_SW0.

Tested via the Linux 6.18.68 OpenWrt backport on an OPPO CKB01 with
GICv2m MSIs: 6-ring M0/AMSS bring-up, bidirectional IP_SW0 heartbeat,
QMI/IPCR DMS, DIAG, and IP_HW0/rmnet QMAPv5 5G data transfer.


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 drivers/bus/mhi/host/pci_generic.c | 60 +++++++++++++++++++++++++-----
 1 file changed, 50 insertions(+), 10 deletions(-)

diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index 6ca69bf2d..a743e5310 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -13,6 +13,7 @@
 #include <linux/dmi.h>
 #include <linux/mhi.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/pci.h>
 #include <linux/pm_runtime.h>
 #include <linux/timer.h>
@@ -1028,6 +1029,16 @@ static const struct mhi_pci_dev_info mhi_netprisma_fcun69_info = {
 	.sideband_wake = true,
 };
 
+static const struct mhi_pci_dev_info mhi_oppo_ckb01_info = {
+	.name = "oppo-ckb01",
+	.config = &modem_qcom_v2_mhiv_config,
+	.bar_num = MHI_PCI_DEFAULT_BAR_NUM,
+	.dma_data_width = 32,
+	.mru_default = 16384,
+	.no_m3 = true,
+	.platform_managed_recovery = true,
+};
+
 /* Keep the list sorted based on the PID. New VID should be added as the last entry */
 static const struct pci_device_id mhi_pci_id_table[] = {
 	{PCI_DEVICE(PCI_VENDOR_ID_QCOM, 0x0116),
@@ -1228,6 +1239,44 @@ static const struct dmi_system_id mhi_pci_dmi_overrides[] = {
 	{}
 };
 
+static const struct pci_device_id mhi_oppo_ckb01_override_ids[] = {
+	{ PCI_DEVICE_SUB(PCI_VENDOR_ID_QCOM, 0x0306, PCI_VENDOR_ID_QCOM, 0x010c) },
+	{}
+};
+
+static const struct mhi_pci_dev_override mhi_oppo_ckb01_override = {
+	.ids = mhi_oppo_ckb01_override_ids,
+	.info = &mhi_oppo_ckb01_info,
+};
+
+static const struct of_device_id mhi_pci_of_overrides[] = {
+	{
+		.compatible = "oppo,ckb01",
+		.data = &mhi_oppo_ckb01_override,
+	},
+	{}
+};
+
+static const struct mhi_pci_dev_info *
+mhi_pci_get_dev_info(struct pci_dev *pdev, const struct pci_device_id *id)
+{
+	const struct mhi_pci_dev_override *override;
+	const struct dmi_system_id *dmi_id;
+
+	dmi_id = dmi_first_match(mhi_pci_dmi_overrides);
+	if (dmi_id) {
+		override = dmi_id->driver_data;
+		if (pci_match_id(override->ids, pdev))
+			return override->info;
+	}
+
+	override = of_machine_get_match_data(mhi_pci_of_overrides);
+	if (override && pci_match_id(override->ids, pdev))
+		return override->info;
+
+	return (const struct mhi_pci_dev_info *)id->driver_data;
+}
+
 enum mhi_pci_device_status {
 	MHI_PCI_DEV_STARTED,
 	MHI_PCI_DEV_SUSPENDED,
@@ -1556,22 +1605,13 @@ static int mhi_pci_generic_edl_trigger(struct mhi_controller *mhi_cntrl)
 
 static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 {
-	const struct mhi_pci_dev_info *info = (struct mhi_pci_dev_info *) id->driver_data;
+	const struct mhi_pci_dev_info *info = mhi_pci_get_dev_info(pdev, id);
 	const struct mhi_controller_config *mhi_cntrl_config;
-	const struct dmi_system_id *dmi_id;
 	struct mhi_pci_device *mhi_pdev;
 	struct mhi_controller *mhi_cntrl;
 	unsigned int dma_data_width;
 	int err;
 
-	dmi_id = dmi_first_match(mhi_pci_dmi_overrides);
-	if (dmi_id) {
-		const struct mhi_pci_dev_override *override = dmi_id->driver_data;
-
-		if (pci_match_id(override->ids, pdev))
-			info = override->info;
-	}
-
 	dev_info(&pdev->dev, "MHI PCI device found: %s\n", info->name);
 
 	/* mhi_pdev.mhi_cntrl must be zero-initialized */
-- 
2.56.1


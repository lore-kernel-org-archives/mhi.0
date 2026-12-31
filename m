Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798716333;
	b=QutMr/TdZ/JqwWtJWhYAS8ZyBJMMPXdS0zV1uhJM1IGWoaCt2R9oGTeG+CCsUe5ub0KL
	 2KFvJHt34cZ3lQosh0mzJW3rt2NXrDMoEXMl1Db1R6w9WOIMSpm1eLOs24nk+SGhUdasI
	 2XuGA5uoVPtE1Oj10Ri49lRP30jd6nO8Zjote+POPCcxog6peThXjVtkxGGyedp1+rqbT
	 cXoD/4WTevkA6Ymc5ij5VPryK25cJi9B4sM2EZp63QumVD0+Jm8xw0RiIgAR+PynLjdt8
	 uHldSRGDfxvdOeL5oiZWqtxrAs3iq9xIUHiCSgOGaxfrlCNgChNRDUQQa/QHkrWp4zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716333;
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
	bh=1Msj4UM4pnV7Y8KizSQJH4jJd/DQMbPkiKIox8FYcrQ=;
	b=EWIqFZtRzhAsksUUOAyJJgu2rs6sgarX2fVURKDaiYstf6iwZYVH1E1DcyVoqC+kKhrW
	 2ICd7r4ilotdsgZ2yBT8I5IUeQvcsuEjG+VcVNMBktg2lUwWrCuUu++wZVHGPSietsBAH
	 2VUgMlwChbi+rKbUlXnJFYjC4ABNWOoSfIMWynsnY+fk6mmNHYLmqwK619nDUBPyhtYRQ
	 YaY5ctnQpnIHpw9+wQ8gBEfY1awOzgizfxKw5qwM8/Aog6jyq2CiJ4OLUBTMXY76Iww7Q
	 Qrus34n/q1hTS5cE6clooawfiyh/DE4idSTTqYsmK+Lw+j0Uhkz+U9LiWJX042iP94A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ioZTSeDh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.14.12
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazolkn19012012.outbound.protection.outlook.com [52.103.14.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7A1606A685
	for <mhi@lists.linux.dev>; Thu, 31 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC7A1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=ioZTSeDh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xoNlBjd7oZ1L1c3YzYczQYjUwZokC2+lQ9/pdHIzY+V5w8aKMuezTM7lZmJ0xOSig4VKQPKmyOrbWPWhYnAiScAllYA9vjZveQ/iwjz30WojGKjYGIf6ATkhbw/YqL4wGXB61qSjTe3TQl5C2PM3q8yWjp1AnhhkkGxQgbIrCf01Vpwm6/KZs57qECRkSF1ZJF1ZXaDfMkXalfRYL9cQhmR1PUM0DLTvbAXpV26gA15dcWXfyI9iEyFPdw1TRSTTBwDXJs6eQkRDNV1N86gMQMAfmEm5Xxv9m3ibZvzbwHQ3hUIAzJU6WdmHAewCx5lMew9EYg6IgxhoaqNoJyelHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1Msj4UM4pnV7Y8KizSQJH4jJd/DQMbPkiKIox8FYcrQ=;
 b=TZPFb//sXbpL25COsqqxx+zxuhq7GqbP8kq5NEAOk7V0R2SmrQKqYbvdanlnixc/ePh8nTktfGf9mUotj4caCwLzIfjeyKaC/AomlnIz+ItUzLECTMhwZhmOtpasxsiKlH8lWr3txPH87Awt65WG3jDWggydPNscfxgjCNT9YzkTwtN47mALWFDyRmFrrhuGDlwFvWQ6ppURuH13sN70Ugqxp6/MVps25+lywyP5u6OYlI9HPpviQs2FfFRCdFRC+7z40NZ2QJD+QOh+/idxUiKEWyUw4ux2Xs4j5DtAUvfBXEqeym90vB1eyv4tBYPZGK8j+IWsXzzV0YKHqm56RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1Msj4UM4pnV7Y8KizSQJH4jJd/DQMbPkiKIox8FYcrQ=;
 b=ioZTSeDhQiHYvGswQfHUcyTYafhK0I4Lf1HrNCmL0c1XD2BjuNXM+XErQ8Gi457TmqXJmQcjP4meKs7DLI/kWPW0uMR/tZlWaxHnKoapA8Mu4uje4sIyvpRTOlDKvH0BVRTum8XsPVxNGEz0OVUSe9Krs9CccN8VlPPtAEMi0klfUtgdjoX48j/reSNla6mFuDIdf25Dspj9zhwBIPj6nLqYHVhr5+GDbD7I5trm1h4NFLz2z5xzG3ZTEx2yoLE7niogAEv1T6TDZ5jy2o0XH+4/EWgz4RzfcvbRqNj0xisDgv9gPBrgpcGLUdc3wth2YGitmS+gEdZ8epxM9IdMcQ==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by PH0PR22MB3126.namprd22.prod.outlook.com (2603:10b6:510:144::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:25:29 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:25:29 +0000
From: Bai Yunquan <liaic@outlook.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] bus: mhi: host: Support platform-managed recovery
Date: Thu, 31 Dec 2026 19:25:04 +0800
Message-ID:
 <BL4PR22MB59586A718020070CA2432F4BB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2PR01CA0194.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::22) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231112507.573161-2-liaic@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: 7b46c683-1752-461c-82ba-08df6730c645
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|8060799015|51005399006|261223233016899003|5072599009|15080799012|24021099003|25031999004|12121999013|23021999003|16051099003|41001999006|25010399006|260925184616899003|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?5eBZ2izKMK+FhHRQUU3vKTsnket3Ma19G4BwdBLXkCtBRxxcwitZ9RQLA2/D?=
 =?us-ascii?Q?MfnuMcFFcC6D5uRv2e2Xdo2pXBLxDnTTUwVn8ou2JEOr591jPCbOFnde8clb?=
 =?us-ascii?Q?i824Gd+oOVUw9JmunOTOQhSbZGYU7NajGpznJoMQBBzfrF0jVEQuqu0oLDkh?=
 =?us-ascii?Q?FJOwbFEzAyu79THsvkDbTTlJyOJ5OpPeWJ62fqKL1pPIaWUrKUKOEWBP9oAh?=
 =?us-ascii?Q?lgJDh3vOWVBRI+FSAXA7yGVkKW4cKuU5eNP3XDol9O/14hytIrlr3prXc4tx?=
 =?us-ascii?Q?9WdCPZ4zCv0Z+8zQVJO+74UmOscd6RwtD6b659+aNb/8ltKu+Kn23/9d/Def?=
 =?us-ascii?Q?Y5P0FUAb5/17NHAXdJcSF52SoNsYRv1TWoutJE/L6XKld6T80x1JAYEC57EB?=
 =?us-ascii?Q?p1N7Ue0ip/xzrdKrWKlR1vkMHnRnWYEs8cdpv7qUpXoAoRufo3nvwQ+2MM/Z?=
 =?us-ascii?Q?yqgdjwQVEzMIdhANeVNqHC3PwDncqEkyRTCEbAYBMIFBxrP0jk2dNp9t05/B?=
 =?us-ascii?Q?shZyc6ogZf4nEP0kW6x4nMRvokWjrYtcqw/fQKMl6ILfs+1f+pD+/jVHDt1q?=
 =?us-ascii?Q?BlM0dJMs3f+YiAXBOIJ0j3C6SE6K3RP3lEjp19FhW0L+gyJMEzVitobOUSbS?=
 =?us-ascii?Q?pnkm36nY2pJ5U7sBAphVczS7JjkDH03LYw0Bg2Ee9ZNhktxhIUmoiSKmfbYi?=
 =?us-ascii?Q?vC+PqJ2SLnA7Ohs6yJ7Ie/H734yRN8eT5RlqsIXSaTC5l+6KK4lvpDTd7E42?=
 =?us-ascii?Q?x2124zIwabEVvZ8wXKjX1wKS9wGi5Mt/1aLCs60mjXywN2yqAO/yTBHE0EWm?=
 =?us-ascii?Q?qJx+SlDXj/ZRDOS+EjiM/M5+xSPQAiNkbX0LsBtph/uafBOkrwflqhs7/hCH?=
 =?us-ascii?Q?RI0aDVzUlCluMTVQ9+6Y6aBFBLGf+brJrTSUWLh/+6Volot6NZL9K/2iVH7O?=
 =?us-ascii?Q?6wtisphiFB/SFYXzCCUt9avarNI/jKS6BoYRBaNhXrvhajz+6IvB0ev9pkpg?=
 =?us-ascii?Q?0uFRbtVDgXaNgs8CF0tUa9WTfO4JFPP6DSuh7litZYHkpqmr6ZCSFCDOH2TI?=
 =?us-ascii?Q?qmCWnFd4?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OfKmFrOEfZJR13NmF6LWkaV4NpZWDn7nlgwNy5zD9aK5YOfASq6Nq5fU2C0d?=
 =?us-ascii?Q?/CAJUsSDkL+HSvzJ0vDEWk39k2u3BaTZTwNgXmXJhGyqIBlHUMQiQoXAoX+l?=
 =?us-ascii?Q?ou6zbnVuGrRtglgZKlA8LAsEO9nwtcgyOyez8PUyQmzwvILyyUtMymY82dG1?=
 =?us-ascii?Q?fIHdDN4bHim2wHohuGzPeQDd7Dze2IKxVaVMs0YlJInjBuw5q8vP1D5cDN4c?=
 =?us-ascii?Q?/4Jd7FFb/FFLkQxIg3zMU9AWe5iFwMKMoIUhQI7W1PfJIo5q/2t2mXzRoSL4?=
 =?us-ascii?Q?6/uO/LjYLwfWhL18R3se4Z+XMM+j2UcoqtE64JGgfuzWwbc+//7lzBZeNcTm?=
 =?us-ascii?Q?Z75pOX3yha1Qkd8nE6NW68Rgc4ZYCasXtDmflAEmmDRNH+WJkxJ86czNBzbx?=
 =?us-ascii?Q?h22fN+FYq/Pm3OnOXbM32Kx8lD3LdnL2Yk7XdSazFRzwsxt2eX6Jj2cPrmZk?=
 =?us-ascii?Q?2HuFa/spguTF8+OY68tE73BwhvKpL5arLfxoL5LBV28oZkwyNRU5r23I3LcF?=
 =?us-ascii?Q?gXSimFMAIIIvxmm+OsjgWy7u2ZEGftW49etv+TydJYxVaNjFTs78ZsLfgR+k?=
 =?us-ascii?Q?R+Nv9M/EgB+9eySOobFoaDS1T3K5gumA+qnlQzpk5preBk6DTQMSBdkVZGlt?=
 =?us-ascii?Q?Enwt7kyTP4ZlE7/QZ8E+FgEa4l+Kz/QPgdPA44FGUjvIUs45CY2u2A7JZBJ9?=
 =?us-ascii?Q?cJosoZTwQqzcmNc731Ex6EWK6mwZLjB0AjIvouWWg3jtIE6nMDEfHUFUKZXj?=
 =?us-ascii?Q?W1sVj9uOeOsre7LAryGrKb/bqcMESa3T2KyAbBuGbP3sibNJ7Q+wr2KUmUvY?=
 =?us-ascii?Q?DNT/0LJvO+H/mxcmy8aaiwx0HDrRJMXpQTeSJtkeg7Q7MpGXA6rW/Ckdxrqf?=
 =?us-ascii?Q?D4LOBo1D0Q2jGbs03pz5c3znlGq23/pQntLAcH4FH+QUdUikZKe6h21u3TfO?=
 =?us-ascii?Q?357ZHfzOz2t2hxi2EUFCfvbjQFTm8DFTce1a7ZZrKNuu1iDwuD4/X5GIPwOY?=
 =?us-ascii?Q?iZkQcEw7U1OWzQuOFFEwXw1gW3IEGQzyGLa+VaQ2gM5NKq8/p2oUBusGsOh5?=
 =?us-ascii?Q?SzA39wNOFt/o7Y6qmTibP4Vp07lpqEQex+FZhYzBEJ/fach3Js6DUA+ong9c?=
 =?us-ascii?Q?eBTT3kQLbbi20foOgVBooehA/uoYkf01tBHmKwd7A870+ms5OyTcrEpSJpJE?=
 =?us-ascii?Q?tdf46tVTymcp0fZd3BVaBxlbmERrvjA3acJg5OfKKW3GRJj41P7OPo2xPvoc?=
 =?us-ascii?Q?2NC15THg1wEHn5IxRL6wcObkjy7Ik9LEOWWBbrSz/8150yiyJL1ZdHvtSRPS?=
 =?us-ascii?Q?UcHti0eB0ICQWeYurES3o3xXWRT+fZw0PrMiKwdCQZHZNOFll3BDeN4ipKNK?=
 =?us-ascii?Q?z8DS1cIXDOVtrTmral0mLudm1YWfoPcCRwWJlLlwSrxAHquwFxJqKLccPWcv?=
 =?us-ascii?Q?IbYC/nRNTHQ=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b46c683-1752-461c-82ba-08df6730c645
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:25:29.5146
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR22MB3126

Some embedded MHI endpoints boot from their own storage and supervise the
host over an active MHI link. On these platforms, host-initiated SoC or
MHI resets and automatic PCIe recovery interfere with platform supervision,
so the host should stop MHI cleanly on fault and leave recovery to the
platform.

Add a platform_managed_recovery controller flag for this model. When set,
the host hides /sys/bus/mhi/devices/.../soc_reset (documented in the MHI
sysfs ABI) and skips in-kernel SoC resets, fails power-up if the endpoint
is already in SYS_ERR, routes fault interrupts directly to status_cb()
once without queuing host state-transition recovery, and omits
driver-initiated reset and re-initialization in PCI reset/AER callbacks.
Because non-graceful teardown skips MHICTRL.RESET and the endpoint's DMA
engine may still hold ring addresses, revoke PCI bus mastering via
pci_clear_master() before freeing MHI rings on fault. Normal unbind and
pci_driver.shutdown continue to follow standard lifecycle handling.

Also switch mhi_pci_remove() from cancel_work_sync() to
disable_work_sync() and disable recovery_work on the probe power-up
error path so fault callbacks cannot re-queue recovery work during
teardown.


Signed-off-by: Bai Yunquan <liaic@outlook.com>
---
 Documentation/ABI/stable/sysfs-bus-mhi |  4 +-
 drivers/bus/mhi/host/init.c            | 21 ++++++-
 drivers/bus/mhi/host/main.c            | 10 +++-
 drivers/bus/mhi/host/pci_generic.c     | 79 ++++++++++++++++++++++++--
 drivers/bus/mhi/host/pm.c              | 11 ++++
 include/linux/mhi.h                    |  6 ++
 6 files changed, 123 insertions(+), 8 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-bus-mhi b/Documentation/ABI/stable/sysfs-bus-mhi
index 8b9698fa0..65828ebbc 100644
--- a/Documentation/ABI/stable/sysfs-bus-mhi
+++ b/Documentation/ABI/stable/sysfs-bus-mhi
@@ -28,7 +28,9 @@ Description:	Initiates a SoC reset on the MHI controller.  A SoC reset is
                 a reset of last resort, and will require a complete re-init.
                 This can be useful as a method of recovery if the device is
                 non-responsive, or as a means of loading new firmware as a
-                system administration task.
+                system administration task. This entry is not created when
+                the MHI controller defers link recovery and reset to the
+                platform.
 
 What:           /sys/bus/mhi/devices/.../trigger_edl
 Date:           April 2024
diff --git a/drivers/bus/mhi/host/init.c b/drivers/bus/mhi/host/init.c
index fd3050889..743ce5398 100644
--- a/drivers/bus/mhi/host/init.c
+++ b/drivers/bus/mhi/host/init.c
@@ -156,7 +156,26 @@ static struct attribute *mhi_dev_attrs[] = {
 	&dev_attr_soc_reset.attr,
 	NULL,
 };
-ATTRIBUTE_GROUPS(mhi_dev);
+
+static umode_t mhi_dev_is_visible(struct kobject *kobj, struct attribute *attr,
+				  int idx)
+{
+	struct device *dev = kobj_to_dev(kobj);
+	struct mhi_device *mhi_dev = to_mhi_device(dev);
+	struct mhi_controller *mhi_cntrl = mhi_dev->mhi_cntrl;
+
+	if (attr == &dev_attr_soc_reset.attr &&
+	    mhi_cntrl->platform_managed_recovery)
+		return 0;
+
+	return attr->mode;
+}
+
+static const struct attribute_group mhi_dev_group = {
+	.attrs = mhi_dev_attrs,
+	.is_visible = mhi_dev_is_visible,
+};
+__ATTRIBUTE_GROUPS(mhi_dev);
 
 /* MHI protocol requires the transfer ring to be aligned with ring length */
 static int mhi_alloc_aligned_ring(struct mhi_controller *mhi_cntrl,
diff --git a/drivers/bus/mhi/host/main.c b/drivers/bus/mhi/host/main.c
index 4d4583962..fe1c5894b 100644
--- a/drivers/bus/mhi/host/main.c
+++ b/drivers/bus/mhi/host/main.c
@@ -173,6 +173,9 @@ void mhi_soc_reset(struct mhi_controller *mhi_cntrl)
 	int __maybe_unused ret;
 	u32 tmp;
 
+	if (mhi_cntrl->platform_managed_recovery)
+		return;
+
 	if (mhi_cntrl->reset) {
 		mhi_cntrl->reset(mhi_cntrl);
 		return;
@@ -520,6 +523,10 @@ irqreturn_t mhi_intvec_threaded_handler(int irq_number, void *priv)
 			mhi_cntrl->ee = ee;
 			mhi_uevent_notify(mhi_cntrl, mhi_cntrl->ee);
 			wake_up_all(&mhi_cntrl->state_event);
+		} else if (mhi_cntrl->platform_managed_recovery &&
+			   mhi_is_active(mhi_cntrl)) {
+			wake_up_all(&mhi_cntrl->state_event);
+			mhi_pm_sys_err_handler(mhi_cntrl);
 		}
 		break;
 	case MHI_EE_PBL:
@@ -528,7 +535,8 @@ irqreturn_t mhi_intvec_threaded_handler(int irq_number, void *priv)
 		mhi_cntrl->status_cb(mhi_cntrl, MHI_CB_FATAL_ERROR);
 		mhi_cntrl->ee = ee;
 		wake_up_all(&mhi_cntrl->state_event);
-		mhi_pm_sys_err_handler(mhi_cntrl);
+		if (!mhi_cntrl->platform_managed_recovery)
+			mhi_pm_sys_err_handler(mhi_cntrl);
 		break;
 	default:
 		wake_up_all(&mhi_cntrl->state_event);
diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pci_generic.c
index 4afa1e734..6ca69bf2d 100644
--- a/drivers/bus/mhi/host/pci_generic.c
+++ b/drivers/bus/mhi/host/pci_generic.c
@@ -51,6 +51,7 @@
  *		   of inband wake support (such as sdx24)
  * @no_m3: M3 not supported
  * @reset_on_remove: Set true for devices that require SoC during driver removal
+ * @platform_managed_recovery: Platform manages fault recovery and resets
  */
 struct mhi_pci_dev_info {
 	const struct mhi_controller_config *config;
@@ -66,6 +67,7 @@ struct mhi_pci_dev_info {
 	bool sideband_wake;
 	bool no_m3;
 	bool reset_on_remove;
+	bool platform_managed_recovery;
 };
 
 #define MHI_CHANNEL_CONFIG_UL(ch_num, ch_name, el_count, ev_ring) \
@@ -1229,6 +1231,7 @@ static const struct dmi_system_id mhi_pci_dmi_overrides[] = {
 enum mhi_pci_device_status {
 	MHI_PCI_DEV_STARTED,
 	MHI_PCI_DEV_SUSPENDED,
+	MHI_PCI_DEV_FAULT,
 };
 
 struct mhi_pci_device {
@@ -1254,15 +1257,57 @@ static void mhi_pci_write_reg(struct mhi_controller *mhi_cntrl,
 	writel(val, addr);
 }
 
+static void mhi_pci_handle_platform_fault(struct mhi_pci_device *mhi_pdev)
+{
+	if (test_and_set_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status))
+		return;
+
+	queue_work(system_long_wq, &mhi_pdev->recovery_work);
+}
+
+static void mhi_pci_platform_fault_cleanup(struct mhi_pci_device *mhi_pdev)
+{
+	struct mhi_controller *mhi_cntrl = &mhi_pdev->mhi_cntrl;
+	struct pci_dev *pdev = to_pci_dev(mhi_cntrl->cntrl_dev);
+
+	set_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status);
+	pm_runtime_forbid(&pdev->dev);
+
+	if (!pdev->is_virtfn)
+		timer_delete_sync(&mhi_pdev->health_check_timer);
+
+	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
+		if (!pci_dev_is_disconnected(pdev))
+			pci_clear_master(pdev);
+		mhi_power_down(mhi_cntrl, false);
+		mhi_unprepare_after_power_down(mhi_cntrl);
+		dev_err(&pdev->dev,
+			"MHI stopped, platform recovery required\n");
+	}
+}
+
+static void mhi_pci_platform_stop(struct mhi_pci_device *mhi_pdev)
+{
+	set_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status);
+	cancel_work_sync(&mhi_pdev->recovery_work);
+	mhi_pci_platform_fault_cleanup(mhi_pdev);
+}
+
 static void mhi_pci_status_cb(struct mhi_controller *mhi_cntrl,
 			      enum mhi_callback cb)
 {
+	struct mhi_pci_device *mhi_pdev = container_of(mhi_cntrl,
+						       struct mhi_pci_device,
+						       mhi_cntrl);
 	struct pci_dev *pdev = to_pci_dev(mhi_cntrl->cntrl_dev);
 
-	/* Nothing to do for now */
 	switch (cb) {
 	case MHI_CB_FATAL_ERROR:
 	case MHI_CB_SYS_ERROR:
+		if (mhi_cntrl->platform_managed_recovery) {
+			mhi_pci_handle_platform_fault(mhi_pdev);
+			break;
+		}
 		dev_warn(&pdev->dev, "firmware crashed (%u)\n", cb);
 		pm_runtime_forbid(&pdev->dev);
 		break;
@@ -1404,6 +1449,11 @@ static void mhi_pci_recovery_work(struct work_struct *work)
 	struct pci_dev *pdev = to_pci_dev(mhi_cntrl->cntrl_dev);
 	int err;
 
+	if (mhi_cntrl->platform_managed_recovery) {
+		mhi_pci_platform_fault_cleanup(mhi_pdev);
+		return;
+	}
+
 	dev_warn(&pdev->dev, "device recovery started\n");
 
 	if (!pdev->is_virtfn)
@@ -1456,7 +1506,8 @@ static void health_check(struct timer_list *t)
 	struct mhi_controller *mhi_cntrl = &mhi_pdev->mhi_cntrl;
 
 	if (!test_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status) ||
-			test_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->status))
+	    test_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->status) ||
+	    test_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status))
 		return;
 
 	if (!mhi_pci_is_alive(mhi_cntrl)) {
@@ -1558,6 +1609,7 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	mhi_cntrl->runtime_put = mhi_pci_runtime_put;
 	mhi_cntrl->mru = info->mru_default;
 	mhi_cntrl->name = info->name;
+	mhi_cntrl->platform_managed_recovery = info->platform_managed_recovery;
 
 	mhi_pdev->no_m3 = info->no_m3;
 
@@ -1608,9 +1660,12 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	}
 
 	set_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status);
+	/* Order STARTED visibility before checking a fault raised during power-up */
+	smp_mb__after_atomic();
 
-	/* start health check */
-	if (!pdev->is_virtfn)
+	if (test_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status))
+		queue_work(system_long_wq, &mhi_pdev->recovery_work);
+	else if (!pdev->is_virtfn)
 		mod_timer(&mhi_pdev->health_check_timer, jiffies + HEALTH_CHECK_PERIOD);
 
 	/* Allow runtime suspend only if both PME from D3Hot and M3 are supported */
@@ -1624,6 +1679,7 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	return 0;
 
 err_unprepare:
+	disable_work_sync(&mhi_pdev->recovery_work);
 	mhi_unprepare_after_power_down(mhi_cntrl);
 err_unregister:
 	mhi_unregister_controller(mhi_cntrl);
@@ -1641,7 +1697,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
 
 	if (!pdev->is_virtfn)
 		timer_shutdown_sync(&mhi_pdev->health_check_timer);
-	cancel_work_sync(&mhi_pdev->recovery_work);
+	disable_work_sync(&mhi_pdev->recovery_work);
 
 	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
 		mhi_power_down(mhi_cntrl, !pci_dev_is_disconnected(pdev));
@@ -1669,6 +1725,11 @@ static void mhi_pci_reset_prepare(struct pci_dev *pdev)
 	struct mhi_pci_device *mhi_pdev = pci_get_drvdata(pdev);
 	struct mhi_controller *mhi_cntrl = &mhi_pdev->mhi_cntrl;
 
+	if (mhi_cntrl->platform_managed_recovery) {
+		mhi_pci_platform_stop(mhi_pdev);
+		return;
+	}
+
 	dev_info(&pdev->dev, "reset\n");
 
 	if (!pdev->is_virtfn)
@@ -1693,6 +1754,9 @@ static void mhi_pci_reset_done(struct pci_dev *pdev)
 	struct mhi_controller *mhi_cntrl = &mhi_pdev->mhi_cntrl;
 	int err;
 
+	if (mhi_cntrl->platform_managed_recovery)
+		return;
+
 	/* Restore initial known working PCI state */
 	pci_load_saved_state(pdev, mhi_pdev->pci_state);
 	pci_restore_state(pdev);
@@ -1732,6 +1796,11 @@ static pci_ers_result_t mhi_pci_error_detected(struct pci_dev *pdev,
 	if (state == pci_channel_io_perm_failure)
 		return PCI_ERS_RESULT_DISCONNECT;
 
+	if (mhi_cntrl->platform_managed_recovery) {
+		mhi_pci_platform_stop(mhi_pdev);
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+
 	/* Clean up MHI state */
 	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
 		mhi_power_down(mhi_cntrl, false);
diff --git a/drivers/bus/mhi/host/pm.c b/drivers/bus/mhi/host/pm.c
index 847774f19..be3796cef 100644
--- a/drivers/bus/mhi/host/pm.c
+++ b/drivers/bus/mhi/host/pm.c
@@ -784,6 +784,11 @@ void mhi_pm_sys_err_handler(struct mhi_controller *mhi_cntrl)
 		return;
 	}
 
+	if (mhi_cntrl->platform_managed_recovery) {
+		mhi_cntrl->status_cb(mhi_cntrl, MHI_CB_SYS_ERROR);
+		return;
+	}
+
 	mhi_queue_state_transition(mhi_cntrl, DEV_ST_TRANSITION_SYS_ERR);
 }
 
@@ -1208,6 +1213,12 @@ int mhi_async_power_up(struct mhi_controller *mhi_cntrl)
 		TO_MHI_EXEC_STR(current_ee), mhi_state_str(state));
 
 	if (state == MHI_STATE_SYS_ERR) {
+		if (mhi_cntrl->platform_managed_recovery) {
+			dev_err(dev, "MHI in SYS_ERR state, platform recovery required\n");
+			ret = -EIO;
+			goto error_exit;
+		}
+
 		mhi_set_mhi_state(mhi_cntrl, MHI_STATE_RESET);
 		ret = mhi_poll_reg_field(mhi_cntrl, mhi_cntrl->regs, MHICTRL,
 				 MHICTRL_RESET_MASK, 0, interval_us,
diff --git a/include/linux/mhi.h b/include/linux/mhi.h
index 63823214f..cc9a9a994 100644
--- a/include/linux/mhi.h
+++ b/include/linux/mhi.h
@@ -379,6 +379,11 @@ struct mhi_controller_config {
  * @fbc_download: MHI host needs to do complete image transfer (optional)
  * @wake_set: Device wakeup set flag
  * @no_m3: Device doesn't support M3 state
+ * @platform_managed_recovery: Platform owns fault recovery and device resets;
+ *                             host stops MHI on fault without resetting the
+ *                             endpoint and hides sysfs soc_reset, while
+ *                             normal unbind/shutdown still follow standard
+ *                             lifecycle handling
  * @irq_flags: irq flags passed to request_irq (optional)
  * @mru: the default MRU for the MHI device
  *
@@ -465,6 +470,7 @@ struct mhi_controller {
 	bool fbc_download;
 	bool wake_set;
 	bool no_m3;
+	bool platform_managed_recovery;
 	unsigned long irq_flags;
 	u32 mru;
 };
-- 
2.56.1


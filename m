Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798716329;
	b=aOSjhxnISWQ4AYGMeSXoSwfILV3MvPOK9C8oBIKCYgSjMUyO8DzF1LzjKP9iMOJg3ZDu
	 aIM505qCR0nrokGAUMhXvv/+0SzQmBtaWPB1KQl159sjBBqgwv89pA9GRDCe+gF0BvcD9
	 KkhkUld0uGFfvtyNOcZ/oVZivHvUmcukkIN8HIik8kRv/f1muLAlNJtBiH59wxszCwccr
	 yUT3o2r9T308DXxQNwmAQY4JheQhOw8GuL9zne07fR4Rlao6rUv8oazLhPoB7aGpVFTEy
	 w9JeFzg1JriWCf2qOxSJ/g4sfC3lxSECE3Ztfz0SB3X6kfYODO2+c+cFcCBiIZdvdmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716329;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	bh=+P5KFgzG6vNlTMKF7BovTQHa8S7CJ589sQ1zIM48PIc=;
	b=llKKpROe9C69U+QZ57nD/6Gwl45gK/OKPQyRJTTm+ODklnniFH9/NtPq6X9SY4Asf0HH
	 8uoxpkmHMv+oSCb+HXnBxe4aS+Q/qxJP4p0D/H7U2zZhwTTbyiWwzmj06ZIbpMNJh+FEX
	 xs1hW0DtH8DEQtaExpx4NgD5GqnwA9QT487qNo0AQdw3JIGrXkp5WeI/payzPcEPAnofN
	 YjLpTusoISbXDAjjGRAmfY4uMM6B/mfA54KPI+5HkS7qocb9e1CuOIao+7Pc94ip++BnD
	 ZZs3o7YHsHsBBaXn+B7CXmzCWjTbRLSAUfWTT8eW2ifMKj8Lmd/qynYQQ6BvItHja8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Zw+Pvvt1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.13.24
Received: from DM5PR21CU001.outbound.protection.outlook.com (mail-centralusazolkn19011024.outbound.protection.outlook.com [52.103.13.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A143A606A683
	for <mhi@lists.linux.dev>; Thu, 31 Dec 2026 11:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A143A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Zw+Pvvt1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aj2/W6VzXrmxFm2nAousBOYrYRZc5OOEd/bftjdXE0QXosB5Qaz8mndzZJTBH+FAPVd4Mitvxbu/hrqnLibMy+Wf/t9xBDZ7bhLwlMfmuOFIZ6yWMRzp6g2R17y0As1yqlQs8gcZE+Fhg1viiXS5kRT8NCDqOGapN57Da3WB/QNaSm4oVH9fjjnfFmncbWJpo4aQGA5+HafavJN1Kb+O2rFfPA+FoRcwb6RrFW0VmTWGPZFZ1MF7dWDZ8+U54DQYW0quv7ONXfIC+QOsEKGbjruvzk8HsX+PSo+waRPg5cF5PVc1O7kukPlCpO3w38cvBtUvm8aOBzFyrMN9Ze82tA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+P5KFgzG6vNlTMKF7BovTQHa8S7CJ589sQ1zIM48PIc=;
 b=GstiQQk5JXg6Oor3gtV3kf5j7tUDzeckMwMbTKOr+nkQ0actT7cCR4f694bfYY82SFzzK/8cdC8hXjFVWFJxUuGEAcfNENPv2F5WcrxF9ZGoEqm3NQ9F+a53qSj4unk9sA2c2cCUa6WrD5kBMXfenyym78fD76kZGXUmNv9iMN+Q67W7z0jIbmeua1HReNzg/OYxU0Z22FIpiJ0ID59FUvoecLc+C1oJb+yaZmvM9j0x+L8ZMNp3bd+H2zP6Oz+z+JsUGo9JgH2678u3y0gd3FZ4b8/LDqc5l3aAHJ0DD4eeMQf9VZ3ywP8puj6YxASvSFer25FbhjRQ8r/mhZ9Rrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+P5KFgzG6vNlTMKF7BovTQHa8S7CJ589sQ1zIM48PIc=;
 b=Zw+Pvvt1JG+MWU6gcQxuJrl3hPv+QfhiJSLHhDh0utL1uTHNi4t6dxk5l34utNIaHLpxo6Js4+jeMHwLpc+0hFRsT17rIiSLo14R6lGGx2e6L7f4cexvfI36vJxw00qjrmeNi+GEp+pnENK4KCMkTh8GeZP4dSEnd+sZN2m2ab4BhlDo7KiSi4r4bfJRjg3HudIeSOP8JA3tA5is03EI+bEYiMLCSkHxQUEZIWU68rht7mVOnLmfxTxvN9xOknX9CwPAbPHDZ7C+rziPbRHl1rdP5FONTe9vi4I2xWTLJ0EWBKe6fjqWtWUNdSVogFgUONvY00uDRS7O70XPXsQTzw==
Received: from BL4PR22MB5958.namprd22.prod.outlook.com (2603:10b6:208:4e6::10)
 by PH0PR22MB3126.namprd22.prod.outlook.com (2603:10b6:510:144::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.804.1; Thu, 31 Dec
 2026 11:25:25 +0000
Received: from BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53]) by BL4PR22MB5958.namprd22.prod.outlook.com
 ([fe80::c924:3091:2ab6:9a53%4]) with mapi id 15.21.0804.001; Thu, 31 Dec 2026
 11:25:25 +0000
From: Bai Yunquan <liaic@outlook.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 0/2] bus: mhi: host: Add OPPO CKB01 SDX55 support
Date: Thu, 31 Dec 2026 19:25:03 +0800
Message-ID:
 <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR01CA0194.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::22) To BL4PR22MB5958.namprd22.prod.outlook.com
 (2603:10b6:208:4e6::10)
X-Microsoft-Original-Message-ID: <20261231112507.573161-1-liaic@outlook.com>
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
X-MS-Office365-Filtering-Correlation-Id: c6cb7faf-5a01-47d4-a404-08df6730c3c0
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|19110799012|6090799003|8060799015|261223233016899003|5062599005|5072599009|15080799012|24021099003|25031999004|23021999003|16051099003|41001999006|25010399006|16041099003|4140399003|260925184616899003|10035399007|3412199025|4302099013|440099028|40105399003|53005399003|1602099012;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?L2NGSFNlU2ZDNk1laW01eXUvaldrVUZEV1VZL25vdk5SdjdnMmwxV0hCVmJ6?=
 =?utf-8?B?TkF2dzVPRk5OUkw3aHZ2d0lOaysvZHd5LzM0bUJEdmkrV2taVWNXZFdQTndU?=
 =?utf-8?B?SWY2Rzk0aVczNExvL0RVMnM4OHl0MGQ1dGY4NnBhTWlUWHJGdWtwYXl2c0o4?=
 =?utf-8?B?NGllcDlKRnFjVWx2QnhrUjVERmZRTUJkek5WNVFaVkdaWTNuNlVaRzB3VjI2?=
 =?utf-8?B?OVJlUm4yNURoZmU5QW9CUHhUV1Via29CZUgwY0dWU2c5VHoyZmhJVStBcUZS?=
 =?utf-8?B?L3dxdDRUZHlEbTM5SDdsQWhtOTFpalRzUXdhTDMxSEhITUZiZGt3RFNBOFp6?=
 =?utf-8?B?aVZEVkdBUTUrUnNWWm5SU21xVjYyZTZ0dWExTWZ2eDBpMHF0Vjc3aTVOVGdF?=
 =?utf-8?B?aFdINGVvNTNmK0JwL0kwdDUwdEd6YW4vbnliT0tBakw5cmg2ajRXSjBpKzdT?=
 =?utf-8?B?UExTQVlCTDRkbE9rQWtSM29ZUGZ3ejdDeWtLYVk0b1ljZHVYMEVUdzlEUlh2?=
 =?utf-8?B?WDRUcm9iWS80bzl4NlNaZnpWUDNKeVp6bVEra3A0S1ovVktUQVNYQnRQeVpR?=
 =?utf-8?B?VUlGeGJwLzFGSzJKTDN5NW40ajNuOUtHclB0eVE4Y29abEZNWnp1RGZvTlU0?=
 =?utf-8?B?SFhqaHI1Ym9xZi9YRVlyRUo3YllUUzJVcXl3UzU0M1dMR1ZaT3dWZVZxRGMy?=
 =?utf-8?B?YVNoNGU5TU5HQSttcmFwa2FUeFhBY2hsTVN5T2F5dERSMTl0K2d4dVdPbkFa?=
 =?utf-8?B?YUJBU2gram9SaWRXekkzOGtvdng0elgvYVpBWEIwSGVYbmFhOFVXNVNZM2FN?=
 =?utf-8?B?a2JmVHV2d2ZKNmk3WDNtaHRqNWxnUkxELzJ0YU1ZcUxnK0lMWFY5aXltN3Nl?=
 =?utf-8?B?YTUybmFua2F5ZHh4WkJ5Wkw0MFNnbHBBakhReitBaGZsaFUrdjQrd3V4bHk2?=
 =?utf-8?B?clpaSjFqd3JLUmQyVG9nSzlOckFmbFBucjBkMEUyMkhyaVpJYU1ZT0U4VmlK?=
 =?utf-8?B?QktZU3RDbHZmVVNmd3E3cXpOUzdGNlpqb3R4QTBRRVBaK0R0WFVQWjlOcUhF?=
 =?utf-8?B?NmdkRmdabTVGVk9ZU3hiZ3hIZEQ3WXNLcDd6T3hJeEJUemNKUitmdWVZTkpV?=
 =?utf-8?B?SDlrS1I5Ym1uU21rcHViNFFaRCsvOC84dFhKam81NEg0RndUVXVJUjF1L3dQ?=
 =?utf-8?B?ZUhhb3p4MVhSVWhNdTIxa25hQXRzZTRlYmFEVStKdi8wZkFUajY5Wldlc2hD?=
 =?utf-8?B?bTgyL1NDM2Y2bE1BWXlwQ1RLc2hUM3RTUGNsSU5wWTdwdWJJdlhvTXJzbjkw?=
 =?utf-8?B?SzY3TlIxWm5McjFPaE5oTUx6bG9VL0tFUHR0V3ZNQ3RKUjMxdWt3OUNRWFNh?=
 =?utf-8?B?WUNnb2d0Z0hMeVF4aVliNEJLVzh6ZDVnM3JyZlRyaHdYYnFsWXJoMkF1OFdH?=
 =?utf-8?B?REYxbDl2UFJDVnZxakZXY0FuaTJjM2VZM1hlYVBpa2ZHTlA3bjVUNGRQNFVR?=
 =?utf-8?B?WnhnQllpVUEzN3RzeU5nMFNMOHdMWW4xcHE1d3VzTUFKejhnQTB3RzZiNVJK?=
 =?utf-8?Q?BYnBVow7zRHXIpd0X4HtA41BA=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cFFWZnVuOC9hcWhiRXcvMERYUmdORGEwcEtubEJIQUtOZUdZb2IvdWRRRzBk?=
 =?utf-8?B?ZWlNVTZadXhhcFZPVGFXK09pMXlsS09lRXhYMm5lcmxESVNiSE1lQ1B3amg0?=
 =?utf-8?B?Q3d1UmVYa3oxcWJES2ViSkdWSDNVMEtLNUVvd1Q1L2svc0d2MHh1a2F3c3dq?=
 =?utf-8?B?Skl3Sktwa1FTNVd2YmVsOVhTVTlSc2F0S21QZTcwUjZVOFFNcmlNdldzR0RE?=
 =?utf-8?B?Ni91ekRmMXN0VzZxUU90VW9Ja0Z4eEZ1MXdoVWcvMHhsMTVkMUVCK01KalFp?=
 =?utf-8?B?Rmp6TGJIVk9LelFjZXZKTDRqQ2lSRGZvM3NFdUExV0I5S1pleG9obGo0bm81?=
 =?utf-8?B?T1JIc1MrQjNXNEozK0JQcmtKeHJ6UzF0THBNR0lsREpmWGxyT0hJbmJ6eXU0?=
 =?utf-8?B?clorSnNFRWFNL2Q5dkQ4MlJRbjB1MlF2eFhmY2VWUG5jOERQSnBOWm1BbGMw?=
 =?utf-8?B?TXRNYllZa3U2bFNEUUxJS01mbmo3Z0l1QlkvYXVqeDd2TTgwdTN0Q2N1amZK?=
 =?utf-8?B?SWRXOFJpVTlpYlB4ZUFMRllSdFVYRFdxNEE4RDFjdldQREpaVTRiRlhvWmlo?=
 =?utf-8?B?ZHkxUjZzcVJQVGV4VE83aG9qdXVPdEZhbmVGZVNPckNsWlVBSm1zQ0o0Rjkr?=
 =?utf-8?B?UzBWbWVIeXUzMG14SG8vdy9rTVdicms3cERaTXZYNU1QTXd6eDlMMXlkelM2?=
 =?utf-8?B?YXZMSWFFOUU0R2pKalhYRkxtOTYvZEhvVmZpTU5nNm5UN1NBZXFLbXpFTkZN?=
 =?utf-8?B?bm9VMm5HUU1zcmQ3a3JtMzJoZnNPbGlFUUdZZk5EbnlXaUV5NE1xZG92T2ND?=
 =?utf-8?B?d1NMS0gzSldTaWcwakJjQUNmbEtyaFozK0dBTVArWGl6aXRHQ2plUTBiYk9B?=
 =?utf-8?B?SmlZaDZ2NkVpNkVBQnZvcG5JUzhrbzJiOW1JbiszZkhqMVVlcjFBMnZXYjR1?=
 =?utf-8?B?SFBjbDRBa3lpVlUwSEZRU2ZYL2ZsWVlIU3hMSFIwNXA1NEkvY3ZBdUw1RTlw?=
 =?utf-8?B?dEhIdW81NGdESnNOR2ZYWlRENlhOTmhoQURmR2pRaXBvT1A4KzY0QTZBb0hl?=
 =?utf-8?B?N3N5cjNtejhMZ0JveThNUXRnWEF0RkVuczc3ZEc4NnY4UjRhMVZwY2ZITFRT?=
 =?utf-8?B?RUNGWkREaGljaVBqZDRnbjR4SFBsY3pNdUpQL1REa1l6eWVpZWxPR3M4NE1n?=
 =?utf-8?B?MlBiNTdaQmlJZUJRRUk0UEFrTUhHYXpkeFJlenhiWTRrUHArT1F3eVk5MGxG?=
 =?utf-8?B?WGNLdFVPY1hkQnpvbGM4cW83M0JQR3oyaVZ4dzVTZXVFSVNpQ1VFWEhpK1Mv?=
 =?utf-8?B?ZHphNzRFNmJGU1FOaUQxMEVPQnNCQ2xsbnJ2a3l5ek4ybi94ZHFmQm1TUC9S?=
 =?utf-8?B?TUlUSlZ4RTZRb3gxczRRMERsTmt6RW13NStIZ2RoUXljeDhVQndTVS9Edld1?=
 =?utf-8?B?aG5OcEI3OU9IdUg2QUcvekNNMlZaanVGMkpSUmNIdkVCNnpOR3Y2akkxMGgx?=
 =?utf-8?B?QmN2WWhvR2ZJMW1PT1B1Z2Irb0hYbElkK28vSDZEYitNSG5GMkVrQWI2RlJ1?=
 =?utf-8?B?YklKSE1qL2lacjc5WThtK1UyNzZCTVJFQTJ2bUhzVGtlL3RIcE5WTEZkQk1W?=
 =?utf-8?B?UnBXYWJnbHBGeDVkZjRldzkxYitrd210cDhzRVF0S2FGUkp2cmZORFNtZ1N4?=
 =?utf-8?B?SHRoQm9PU1Y2elpzcXhqT3pyWFRuOVByczR0MGpGY1ZXY0JvUW1UZ1U4eFFu?=
 =?utf-8?B?cVk1UXhaUTJaYi84YkRJeC8wSFY2MXN1YUE2ZEdWQ1gwTUlmSmRWSlNuYWFt?=
 =?utf-8?B?OHYyQWRjSXYxWU1RKzVxZi9rNDFoRklRZW1Lak1iYjBNQktrYk13a3lBSmxx?=
 =?utf-8?B?NTJVRWFhU1I3bE5OeVN1UjY0dEcvTStKYTNLZ1gzQUp3NnFkZS85RWttR1Zt?=
 =?utf-8?Q?Ac/eLan/jrE=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6cb7faf-5a01-47d4-a404-08df6730c3c0
X-MS-Exchange-CrossTenant-AuthSource: BL4PR22MB5958.namprd22.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 11:25:25.3101
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR22MB3126

This RFC series adds support for the embedded Qualcomm SDX55 modem on the
OPPO CKB01 (SoftBank Air Terminal 5), an IPQ8072A-based 5G CPE.

Unlike standalone M.2/PCIe SDX55 cards, the CKB01's soldered SDX55 boots
from its own NAND into AMSS and actively supervises the IPQ8072A host
over MHI IP_SW0 (channels 46/47). In addition, its PCI IDs (17cb:0306
with subsystem 17cb:010c) collide with the Foxconn SDX55 entry in
mhi_pci_id_table[], which uses MBIM data channels and omits the QMI and
IP_SW0 channels required on this board.

Summary of patches:
  1. bus: mhi: host: Support platform-managed recovery
     Introduces `platform_managed_recovery` for endpoints where the
     platform owns fault recovery and resets: hides sysfs `soc_reset`
     (updating Documentation/ABI/stable/sysfs-bus-mhi) and guards
     `mhi_soc_reset()`, fails power-up if already in SYS_ERR, routes
     faults once to `status_cb()` in an atomic-safe manner, orders
     `STARTED` vs `FAULT` with `smp_mb__after_atomic()`, revokes bus
     mastering via `pci_clear_master()` before non-graceful teardown,
     uses `disable_work_sync()` on unbind/probe unwind, and stops MHI
     cleanly without driver-initiated reset/re-init on PCI reset/AER.
     Normal unbind, `pci_driver.shutdown`, and existing `no_m3` runtime
     PM behavior (e.g., qcom-qdu100) are preserved unchanged.
  2. bus: mhi: host: pci_generic: Add OPPO CKB01 SDX55 support
     Reuses `struct mhi_pci_dev_override` with a generic
     `mhi_pci_of_overrides[]` table and `mhi_pci_get_dev_info()`
     (checking DMI+PCI first, then OF+PCI, then the PCI ID table
     fallback) to select the existing six-ring
     `modem_qcom_v2_mhiv_config` with `mru_default = 16384`,
     `no_m3 = true`, and `platform_managed_recovery = true`.

Design notes for RFC feedback:
- Machine compatible vs PCIe child node: this draft mirrors
  `mhi_pci_dmi_overrides[]` with `mhi_pci_of_overrides[]` (constrained
  by both `"oppo,ckb01"` and PCI VID/PID/SubVID/SubPID) to avoid adding
  a new PCI MHI DT binding. If maintainers prefer matching a PCIe child
  node under `&pcie0_port0` (`pdev->dev.of_node`), we are happy to
  switch in v2.
- Why `no_m3 = true` is set: `0000:01:00.0` advertises `PME(D0+, D3hot+,
  D3cold+)` in PCI PM Cap [40], so `pci_pme_capable(pdev, PCI_D3hot)` is
  true. Without `no_m3 = true`, `mhi_pci_probe()` enables runtime
  autosuspend and transitions the modem to M3/D3hot on idle, which stops
  the `IP_SW0` supervision heartbeat. Setting `no_m3 = true` keeps
  runtime PM active (`runtime_suspended_time=0 ms` over 4h 17m live
  uptime) without changing upstream `no_m3` handling for other devices.
- Known limitation (system sleep): this CPE does not support system
  suspend or hibernation (the SDX55 enters SYS_ERR on PCIe D3hot while
  in M0 and expects continuous IP_SW0 supervision). Rather than adding
  an untested system-sleep quirk that blocks suspend, it is intentionally
  omitted from this series.

Dependency / companion DT series:
The `"oppo,ckb01"` compatible string is documented in the companion
Qualcomm DT RFC series:
  https://lore.kernel.org/linux-arm-msm/BL4PR22MB595822D155C3E5552B27DD97B22FA@BL4PR22MB5958.namprd22.prod.outlook.com/

Testing:
- Compile-tested commit-by-commit with `W=1` (ARM64 gcc on `mhi-next`,
  ARM64 clang + `allyesconfig`/`allmodconfig` objects on `net-next`,
  `x86_64` with `CONFIG_OF=n` and `CONFIG_PM_SLEEP=n`, Sparse `C=2`, and
  `checkpatch.pl --strict`).
- Host unit tests exercised atomic-context fault handling, early POR
  fault + `STARTED`/`FAULT` re-queue ordering, probe error unwind,
  single PBL/EDL/PTHRU notification, RDDM with/without `rddm_image`,
  `pci_clear_master()` before teardown, `remove()` `disable_work_sync()`,
  PCI reset/AER callbacks, and all 32 OF/PCI + DMI fall-through cases.
- Hardware-tested via the Linux 6.18.68 OpenWrt backport on an OPPO
  CKB01 with GICv2m MSIs (including the latest `oppo-ckb01` build across
  repeated cold and warm reboots from both external USB and internal
  boot media, plus a 4h 17m continuous uptime run with zero MHI/PCIe/
  QRTR/rmnet errors):
  - `mhi_pci_get_dev_info()` matched the `oppo-ckb01` override on every
    cold and warm boot cycle, reaching 6-ring `M0 / MISSION MODE` with 8
    GICv2m MSIs active (MSI address `0x0b00a040`, data `0x01c8`, IRQ
    61..67) and no `SYS_ERR` or supervision watchdog resets.
  - `/sys/bus/mhi/devices/.../soc_reset` hidden.
  - Runtime PM with upstream `MHI_CB_EE_MISSION_MODE` untouched:
    `0000:01:00.0` advertises `PME(D0+, D3hot+, D3cold+)`, yet under
    `no_m3 = true` stays `control=auto`, `runtime_status=active`,
    `runtime_active_time=15,469,479 ms`, `runtime_suspended_time=0 ms`
    (confirming `no_m3 = true` alone prevents runtime suspend).
  - Bidirectional `IP_SW0` heartbeat (`mhi_swip0`: 138,187 RX / 144,426
    TX packets over 3.5h, 0 errors/drops, ping 1.35–1.62 ms).
  - `DIAG` (ch 4/5) EFS HELLO (`bad_crc=0`, IRQ 63 incremented), `QMI`
    (ch 14/15) & `IPCR`/QRTR (`qrtr://3`) DMS match.
  - `IP_HW0` + `rmnet` + QMAPv5 dual-stack IPv4/IPv6: 32,052 cumulative
    `mhi_hwip0` RX frames / 83,114 `rmnet_data0` RX packets (0 errors/
    drops), 1 s `ifdown/ifup` reconnect, and earlier 5G NR SA n41
    13.6 MB burst download (2.11 s / ~51.6 Mbps, 0 errors/drops) plus
    post-WDS `mhi_hwip0 down/up` bounce.
- Pending before non-RFC submission: `LOCKDEP` / `DEBUG_ATOMIC_SLEEP` /
  `KASAN` runtime regression and native upstream DTB boot verification.

AI assistance disclosure:
AI coding assistants (Antigravity / OpenAI Codex) helped refactor the
downstream CKB01 patch into these two commits, backports, and host
unit tests. The human submitter reviewed all patches, hardware
evidence, and licensing.

Base commit: 2e0e254f096341899320821cfac61cb0a2f1e0ea

Bai Yunquan (2):
  bus: mhi: host: Support platform-managed recovery
  bus: mhi: host: pci_generic: Add OPPO CKB01 SDX55 support

 Documentation/ABI/stable/sysfs-bus-mhi |   4 +-
 drivers/bus/mhi/host/init.c            |  21 +++-
 drivers/bus/mhi/host/main.c            |  10 +-
 drivers/bus/mhi/host/pci_generic.c     | 139 ++++++++++++++++++++++---
 drivers/bus/mhi/host/pm.c              |  11 ++
 include/linux/mhi.h                    |   6 ++
 6 files changed, 173 insertions(+), 18 deletions(-)

-- 
2.56.1

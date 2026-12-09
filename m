Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814906;
	b=B/dKmN8bsf1ynrTIjK3s+OzG5UABjDhc+vYWDj5HUVRSjv06stwNcGs6fk98HNlnjJSy
	 8E/qcQiqckSm0kQu+acbPciujsA9I7wLccjcfSYoqHC/tMiCA2045DpBiUM3ogz1dzBHF
	 j0PCR7uD0LHezrEUy1O16mbEE+GFCPUb7e6c4aTZZjypxm/EIw3lXhfDW2BQrTEXF5Afs
	 vKZ90ObD+yoF49AGmdDIaHU7W7GwNd12rGh8TEMlX4rGXcdGrjj188g0jyqgUXyEzin2+
	 Bp+2D5Gpbm5fyOP+RNTwxRysbGNUaEveSWj+lNGHzS9BMBNyG57dCI7EmtOBbnurVaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814906;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=CB1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=;
	b=2CN6eJQKANpW9Lb1qYH9Fodp6y6KSffY34AGlAKy49ixcyt7b0o+VV2oiu5qLZ95CDJl
	 Goav1J/qQLGdIyW0KN5SMKMnadabVWUxsE4PsrTHtnQpUAEMyFlkaToknHAwfGqIgq933
	 Q70A7o2G9qOLGDRQGUnJVR9lUVdBaEcxwY1gd7ZYpEYIl1IH7AF0TjzveNfoVY09G+LmD
	 DpzfyKlLYrwl13ztUeQRi7Zg4R+/OE51MGj0s8SAA3d3UQEtqJkBC+WFEI4cl3LBpmcVJ
	 XzKfAmKCOTLCxJVlhQx/SyGNT38MCZ3EfSrhiBKCxcLGXgQtz/Swtk5C3xf2bHBq0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C7VGsua8;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F1B606A330
	for <mhi@lists.linux.dev>; Wed,  9 Dec 2026 11:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F1B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=C7VGsua8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=CB
	1NBqF2KAYQLD9Sao+b7u77uRI24LO4wRGD7t+wtG8=; b=C7VGsua8zdrlbKzNaw
	ThmRioQHmi9NNcu4eNQauey5C2JP+iVzeOf3yMxiI96TBTzRww6RZdQy25apgbee
	nc2/rSjhkcuaIWPQzyQf/W3uyEa9ICyES+5L/EGE4EGmlPgtS1x9Srv0+6tB2V0b
	UcSQbGhvxr0uB8QwcwDwzz/As=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDXP0kiOBlrJ5jVNg--.4755S4;
	Wed, 09 Dec 2026 19:14:45 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH v8 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
Date: Wed,  9 Dec 2026 19:14:40 +0800
Message-ID: <a5592d4b620ebca6bd290bc9d8d7e3eabd7ee6be.1796814618.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796814618.git.zwq2226404116@163.com>
References: <cover.1796814618.git.zwq2226404116@163.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXP0kiOBlrJ5jVNg--.4755S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7JFWkXF4fur1xKr4kCw45KFg_yoWfCFbEg3
	4kXF9rJrW3Ja40kr42gF43uryftw10qF4kXFn3trZavry7XFy7W3WkZr4Dtr90yrnruF9r
	WrnrWa4Fyw1fJjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_2Nt7UUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9AU4j2sZOCWW2wAA3k

Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
ADB port through the wwan subsystem.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
---
Unchanged from v7 2/2 (Reviewed-by: Loic Poulain).

 drivers/net/wwan/mhi_wwan_ctrl.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wwan/mhi_wwan_ctrl.c b/drivers/net/wwan/mhi_wwan_ctrl.c
index a31d8540fbb8..50a3a940357b 100644
--- a/drivers/net/wwan/mhi_wwan_ctrl.c
+++ b/drivers/net/wwan/mhi_wwan_ctrl.c
@@ -263,6 +263,7 @@ static const struct mhi_device_id mhi_wwan_ctrl_match_table[] = {
 	{ .chan = "DIAG", .driver_data = WWAN_PORT_QCDM },
 	{ .chan = "FIREHOSE", .driver_data = WWAN_PORT_FIREHOSE },
 	{ .chan = "NMEA", .driver_data = WWAN_PORT_NMEA },
+	{ .chan = "ADB", .driver_data = WWAN_PORT_ADB },
 	{},
 };
 MODULE_DEVICE_TABLE(mhi, mhi_wwan_ctrl_match_table);
-- 
2.53.0


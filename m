Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797939061;
	b=Qczc2pqQVtXOqNUGgErFWpxTjeRbS5YPgpT2Col0959C47zsZL7Y3TEJEg6tkzQcoFOB
	 44EOB+vwxfi4bAdNGfD4xdRQil8Vfn5HoIj3LwENI/IeufeAxQcM2/yEsDR44QKe2vzvP
	 KJVNAaVpCr3E+E+jZGdSggQ82WfJaJEfLBtoBZBjyRE6RmvORAgv6FvIHfjpe8M+UOqxJ
	 pjyAswYOFW2dLNUsULu3D+H1zmOpIJpwgOcfP8EpGSk89zKGhvCF9qoqK/HlSF3VfkyIK
	 pacQYmhgz79RnOWKpHBdtZc5XGzM5U+G17815xqziXUNbfw+2AJQcMsoz41ni1eY2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797939061;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MYQgtrZ6UfUVqXok5hqHWhcVm/JhkgwAIT5WFfRFzdE=;
	b=GuGF6lmLhPfFOfWNtS2XLVdVQhfED4ptbhFvckUbUnUdlaxs7PRFRNM+/T87f6yEVGYo
	 uBoYTMqCB5wI6H2M794O6i5+mIzfKitkXIDWUmyhLjstTxpg5XoCVnMmxFAeItMVmdzK9
	 QMmXBcrlrqA0yDee4INkTrd/dCC1sog0gjfCRELQjnqRE7T1ltIyc5NCUKaNyaZFslopF
	 o1CiVH4aZ838QcE4XyH8kucGadN8zvZcJ/OeXiFWoi6rz0dzzchCg1WP73sFIoDKWh4XS
	 aQc3PGkhhfc5DB2OZNw8i9Nq0aji1wsCM0cO3K2ZMNHg/JUtHVpgScYH9f9x193mG8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UH3zkgfa;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45224606A333
	for <mhi@lists.linux.dev>; Tue, 22 Dec 2026 11:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45224606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=UH3zkgfa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MY
	QgtrZ6UfUVqXok5hqHWhcVm/JhkgwAIT5WFfRFzdE=; b=UH3zkgfaVIl1Dl3BAy
	7yNc1vggLcVhxc/X4x5ktLvl2pV0DkBc735+//F3Y5ujuySL98qriTn9tng165WU
	aYq4YZqHs2CqjxNA2CtQg/THhujnMhiBOqEM+WzQDYB4GdmFb39tC9X2PrBmdP5N
	fxWKIbfMHaXY7krrdolFJJUv0=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDnD0FeXypraFUZQw--.42683S4;
	Tue, 22 Dec 2026 19:30:41 +0800 (CST)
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
Subject: [PATCH v11 2/2] net: wwan: mhi_wwan_ctrl: add ADB channel support
Date: Tue, 22 Dec 2026 19:30:37 +0800
Message-ID: <9e42a35667d41298ee4eeebaa2ece52c040070b2.1797938360.git.zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797938360.git.zwq2226404116@163.com>
References: <cover.1797938360.git.zwq2226404116@163.com>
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
X-CM-TRANSID:_____wDnD0FeXypraFUZQw--.42683S4
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jw1UJF1kWF47Xw48Cw48Zwb_yoWfZFbEg3
	4kXF9rJrW3Ja48CrsruF43urWft3W0qF1kXFn3trZavry7XFy7W3WkZrs8tr90kr17uF9r
	urnrWayFy34ftjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sR_2Nt7UUUUU==
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC8wFVrGsqX2EVSgAA3r

Bind the MHI "ADB" channel to WWAN_PORT_ADB so userspace can access the
ADB port through the wwan subsystem.

Signed-off-by: Wanquan Zhong <zwq2226404116@163.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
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


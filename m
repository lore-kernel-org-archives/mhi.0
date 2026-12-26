Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285652;
	b=M26NdfEMOJTbPJ4BPWaTPtdUZ4zaO2ZI8VOlB15FLLns0e99D5mVjF4iyfCVuY7gI+/Z
	 jmSKjAgylGxJlDu2/qXUAQzpqzeDhLHd0sCPKqzRjRhApPAVtM2usoOmo7ij6RVKtr5ct
	 NI8VyJnloBrprrhGxa02DfsJm2AActYHfybO60a00inD2lqoDWn1+Bi4kKPGOpEQkdjc9
	 JfHuuhNNxI0QojcDtWmMiFQculEM7fFLKieoCGI1wRbSlxOBhsj4Sd0OZS533+VYuvshm
	 tVeNDS5USxV/g7d/w7iTQrzm8i2C0fyGRluMjCZ6Vky79mxrixvEKaUbMDfTLlriXDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZNFbOYHLwiOeshWu2LokivaArxt1bhmZr4fqhAfGm98=;
	b=jwpApLiokdOWXT2yD3DnAmCuMUExXJW+4QhFswz+c2Runwwt9Ck5mOcmswqUVcXhIIcX
	 afIofATQZYvYbduCntc/JEOVDfSltFmefbw3Y5XenCQ+shQNEMKjLUfYkhGLhM8I4KgPl
	 eLiMpSBqBrnmtAGUw1Ig7UhSPqC/7A/Sawzk5tKcaP85Hwp4snl98BawT2SSo6wbCfo3u
	 QmYCYF8x1+nCEPcThA5DJ3N4UlHDrrpl+++bTZLhzsY4zh9ehP0o6P1fv0AxMT7K1y9yY
	 fwuXCuOY60z0qH3+SB7FB0JwwHvgqdWLQix/PwjVnpDAWKDCI3gds9+VwDu72C7SIEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1HLvGz+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE48C606A320;
	Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j1HLvGz+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285652;
	b=Al8GkMVQZA7byMbvPbMOCTAVGfmkJKBlc1WqC2+/gTMhC+xK9p3F9gSSJtA76NhA6Foc
	 V5AJH283AG0O8iUp5efULP5Ov7moUe095Xp/jtRuJ5orhsa8t7Csdw4+OjKqFHKsYaAqW
	 BsS799Ky0QwZvTK37vteloo716zaouGbl0JtQVZC2heNnCyJNpoj3Fp5Dp+iPBoY6ZNFM
	 ICwJmZIv8qkLOA31NWdaZ0+nUxQxNzSOx1WoQhr/f/hVLP2w85zRX1ZOiEFJkfVdmuqNq
	 t9gbIqkNsjfUsmnI+vUbozX4SRmY9xbETAt1uVNd2Kj8FidJbIr2R+l5EMCgHeD74sA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZNFbOYHLwiOeshWu2LokivaArxt1bhmZr4fqhAfGm98=;
	b=ZIacWrfAGiuSPL4wnwBz43dqR4xrHp+Ad9aKvLBFS29scQfA9aSgHDn+lL/qx1lZ8F7L
	 3GDzOHv6RNEVkOtdv+eMmCPUfWoTv0PuBpLEZgBk4I5355gscXI6NLR3KYWuX6KYUjoMc
	 f9qAGqL6NRQ0vLYiNrkN+xdX5AzbywBab+mR4S0HF6N04ahB0Qo5eq17+BPtl3DXzhP+L
	 j5ungHRb/VDkv3J67shwDbxo4zHiwtWM8/as85PW5SFH5dTlkG3w/hxjFaiwHF6di9DXJ
	 d7UZ3tz37uIOQpHBo2Upu72qFp75Unk0Y5BH0XWyGRjuKLI64LDYTlEtsWrKvzixyNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1B3D71F000DA;
	Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285652;
	bh=ZNFbOYHLwiOeshWu2LokivaArxt1bhmZr4fqhAfGm98=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j1HLvGz+Mcd3fwnYJtuMOAuwgfPG+8kiSGXReBJE3M0oJIjhCYvwVgrPQOaVX+wSr
	 JjHS9BcaDNfHgTs/8wO0W0wiTYXE3gOa1oZRDXC0XcuvfQ/a9O+6YUkB2vmxpmMoXW
	 cgXIkKOVuiXZhg6dE1ud0VARosNaA6Ak43qE28R54gCsg3XbLBE3pYCu47vLHEDPWY
	 JvpjPhmLYJcC2pUhsflV8sYcE8BXtTpH0zJPPXYmBEHNaGOuQC3jjQaTNF1HqP28Om
	 rmkwX/ABsdyngZ5uxPRknK3Z2m81LLAHTJjQSebiWlYduJfdyltmlONOpbGYD5gAbb
	 vR3aGVhM/O66Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BD2A57C0C;
	Sat, 26 Dec 2026 11:47:31 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:47:31 +0000
Subject: [PATCH 1/3] bus: mhi: host: Validate channel event ring indices
 and count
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
Message-Id: <20261226-bus-mhi-host-bounds-v1-1-d08d61eb9237@gmail.com>
References: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
In-Reply-To: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
To: mani@kernel.org
Cc: linux-kernel@vger.kernel.org, jeff.hugo@oss.qualcomm.com, 
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285650; l=2323;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=C6433OJeZQmkanyPZ0j+f1fUmMD+zZg9vkVnYJsQkEQ=;
 b=4mHoEZxYZtsG2FzVJdPdtRbebKxPvkfpbm3cO4p6z5eRxBRnXPZOW3MkSzCB1vfViz6rTFANB
 IQtAsbsvS/6Bdd0jx6iJI/4RS+OdrQrJH7HWcmDuic12vS9P6J1MpFp
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

parse_config() calls parse_ch_cfg() before parse_ev_cfg(), and neither
function validates config->num_events or ch_cfg->event_ring against
config->num_events.

If a controller configuration specifies an event_ring index greater than
or equal to num_events, later code such as mhi_register_controller(),
mhi_probe(), and mhi_reset_chan() indexes mhi_cntrl->mhi_event[] (and
er_ctxt[]) out of bounds. Similarly, if num_events is zero,
kzalloc_objs() returns ZERO_SIZE_PTR and mhi_register_controller()
dereferences it even for unconfigured channels. Because num is signed
int (assigned from u32 config->num_events), checking num <= 0 also
guards against values above INT_MAX wrapping negative.

Reject num <= 0 in parse_ev_cfg() and validate
ch_cfg->event_ring < config->num_events for all channels in
parse_ch_cfg(). Offload channels cannot be exempted because
mhi_register_controller() and mhi_probe() index
mhi_event[mhi_chan->er_index] unconditionally.

All in-tree MHI controller configurations audited (pci_generic, ath11k,
ath12k/wifi7, qaic) have non-zero num_events and event_ring < num_events.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/bus/mhi/host/init.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/bus/mhi/host/init.c b/drivers/bus/mhi/host/init.c
index fd30508..9e04362 100644
--- a/drivers/bus/mhi/host/init.c
+++ b/drivers/bus/mhi/host/init.c
@@ -697,6 +697,10 @@ static int parse_ev_cfg(struct mhi_controller *mhi_cntrl,
 	int i, num;
 
 	num = config->num_events;
+	if (num <= 0) {
+		dev_err(dev, "No event rings configured\n");
+		return -EINVAL;
+	}
 	mhi_cntrl->total_ev_rings = num;
 	mhi_cntrl->mhi_event = kzalloc_objs(*mhi_cntrl->mhi_event, num);
 	if (!mhi_cntrl->mhi_event)
@@ -822,6 +826,12 @@ static int parse_ch_cfg(struct mhi_controller *mhi_cntrl,
 		mhi_chan->buf_ring.elements = ch_cfg->local_elements;
 		if (!mhi_chan->buf_ring.elements)
 			mhi_chan->buf_ring.elements = mhi_chan->tre_ring.elements;
+		if (ch_cfg->event_ring >= config->num_events) {
+			dev_err(dev,
+				"Event ring %u not available for channel %u\n",
+				ch_cfg->event_ring, chan);
+			goto error_chan_cfg;
+		}
 		mhi_chan->er_index = ch_cfg->event_ring;
 		mhi_chan->dir = ch_cfg->dir;
 

-- 
2.98.0



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792856;
	b=LsiwUiZUXpJS0LJH9oUgUexmBJp369Ffxrbpf3TWM6WHdvbgBt7z77sBh/xLIs9cXrzX
	 QdrdHiPolhzyMtRuS0xb+doBFflBJS0vew4UQ0fHz6Hn9CMgSYX1zfURtbxbD7tzG98Sn
	 PiWx2pgB1YE9KOqXhDYaMPCKahuIPW9eNYY2GufPwX3m8pvvEjYwQ4na3dNj8BQZuGngg
	 e0Cdt0onkjILU8PEZcdpghPrgufMZg+od79qZXpx8cOVj1UsAS3UDbq3e0D99EZIM/jI8
	 NK4Dkf+gqVDaIMWsiQskwREveCtQCZPOyrWepX5wL0BUE3GGWJZgWcRWgzJGSjMHtxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
	b=Y4+pQP5dhS06EZipi28l09xzVSZ4zuMEzxWTr/cA2iQisvAFiyTMRQ2XG/9g6vbYtlzh
	 od2nS5VDVdhdH2y7cfsdvsLQZrZx/swKVtR4ON6yvBsJuWlN6A+w46YzLD3k9k+0gc2Nt
	 mhEQl6Ht5e9cE+FSsskPPBAF5Iy4wycFj/+4wq0i1kkeYK8fHJGM2EzlRS3RaKWg0oq7d
	 lVC4MYhcr5BLELp0BIatO31XEwZPCfGlfmpSb1qpCJtSNsr6Wvwi3QyviggDbUY9ti6J7
	 4wFz1BwhaHAna33d2VMPjvzKX3Q2oOHWwIMlE0ZofIO03p4PGcXU8YGqHpiLg0GFNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+DLJ87X;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE40606A334
	for <mhi@lists.linux.dev>; Sun, 20 Dec 2026 18:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DE40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+DLJ87X
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-49429181ce9so2292305fac.0
        for <mhi@lists.linux.dev>; Sun, 20 Dec 2026 10:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792855; x=1798397655; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
        b=R+DLJ87X4lei7VD7qKuMJzjX8qotzea2nfnBZ0yzNAM2855nvtuDtkPRwIqz+Ew693
         h8jq9L/eOLjtZlpF+nOUzwImzUEZRly7W3u7bgtjnnaLjpxbprx72hDZtNkAlYCwFRg3
         XB8v5I6ofkTM15YlviDo1YwvpQJC24GQYobnI16mx5F9HAjdvdsXnXulUWtOL4kqjvPD
         FrXvYAAA4f9BcQYDreTapLDxC6CvNg5UopdvUpTL9XZIBm2zgv0nD7ehvqpPGMnPCKNF
         BQZQTDqA5xpY1ieyrcMNHB5ti+ZPyljVvvQd57H6uoucmZXqJpHPnygkD5enoid9AAq7
         VILQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792855; x=1798397655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
        b=dI3jRGza7kgxgQP2l/DfEt0WfP/VF/TZNr/2/c/oW8pQ0blKqrauqP/FinR8H+4Z1V
         bzzrr6zgIc66YlcHtqDz3IHz/38+FBW+Kj5QONVepETmig2zsthK10fkWM65SSm0REIb
         NQswntioiInwjNH4895zLLCA7uDjPgDP2dG7R0pA0muw0NthEG4lATakp48RHww654Ou
         s5dZowA3jNt+qN00b9WrIw88Q4tGp6uebiSOuUKemv1wshgvpMLh8aedKSmbjzIY1Uda
         OiQxWEhqC+/J2vJG4cd/Stq+ECFJMPK8IVU8N62LrhD5q4VhNlNIm/8TBpI7Rat0Rxb0
         2HGw==
X-Forwarded-Encrypted: i=1; AL+hErEtGj8v+QrBTq8QHHSNK1iJWdEdCia5YxRp7KvKo/qtUYO6AtvDGTphkyoIk/oD1p3X2ss=@lists.linux.dev
X-Gm-Message-State: AB4q+uFOUg3PX1/xaRbhFbVM1k99d7aUDYhgh2+CNy4mrs9oh4zdiGjm
	Ag2VKFhWy3R2Iw2AsD0hf4bVcK7ibcIRKwiVqmWDkxTtqGvgV5wetRlK
X-Gm-Gg: AZFdTZe5pCVUIsJ/bYLS9V7ffn609EyhOu3TaKo+Y6/sv1SHY6GFZ7Nx+RWSuk97WpO
	kv3nJE26Ro44rIu0SYM4syvHhXMj4lZN/l25iTDvrgCYtaVsmz8naMmttuvagbTXT5+tZ5eujdE
	1U+NWMPlwA6oTUhyx1PdlmKvtNprg6+IGIjlU14lYrZDu9Qf4FWG4156xT2Wv0NXpKVZ9EAbUNY
	IzQmKC54xtgQisqPgVRFMGl1LYx39Uas8N937V8kgLhwuwkmBTeAHQEQ9m9GMl/uDRAEbj6FdER
	S6YEGL1PFW3WdgrqcXd2yhn99WcASJGRchi5x2/qb47rsrdSWpGfb+3nLMRAMqKzoOM7HuUn7OP
	o6WrwKB6K5scm4fglNvPyuWW/o6lJ3NpktcdG0DvjA74Nbqd+6jFBZ6x6Anc5P765xTEiud2i48
	Zcwqj+vj9n/LuhiXTg1e13HAZ/KBIVnUgvUS3BEY6rCvtl/QwkWZdH/4P2RDyjOVmjDxksvLPdA
	UplTGuk9FynXOj33ZdxAMSDd8GMxMMM0xZmlWi81ZYHYi4JiWF6hHSLVuTaP/8KHbAvXGjXEKZO
	TfY6e3GOqfSg5kR31DMpRtn4ZOVVXSOQaORvYPP7Jv8qL5+KJJ5BA+h4IVLGHM8cEF0RclPH0M4
	uewZJ8/iOc4lY+/SMLNchlwQ169/9RTBCWOYgpBs=
X-Received: by 2002:a05:6870:21f0:b0:49e:691c:1bdb with SMTP id 586e51a60fabf-5121e80bef6mr4081365fac.32.1797792855015;
        Sun, 20 Dec 2026 10:54:15 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm5326183fac.3.2026.12.20.10.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:14 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Yuho Choi <oss.patchbox@gmail.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] bus: mhi: ep: Fix slab cache destroy order on registration failure
Date: Sun, 20 Dec 2026 18:54:09 +0000
Message-ID: <20261220185409.3912428-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mhi_ep_register_controller() creates ev_ring_el_cache, then
tre_buf_cache, then ring_item_cache, but the error labels release them
as ring_item_cache, ev_ring_el_cache, tre_buf_cache.

When creating ring_item_cache fails, the code jumps to
err_destroy_tre_buf_cache, which only destroys tre_buf_cache, so
ev_ring_el_cache is leaked. When creating tre_buf_cache fails, the code
jumps to err_destroy_ev_ring_el_cache and then also calls
kmem_cache_destroy() on the NULL tre_buf_cache, which is harmless but
shows the order is wrong.

Swap the two labels so the caches are destroyed in the reverse order of
creation.

This was found with an experimental script that looks for error labels
whose order does not mirror the order in which the function acquires
things. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no MHI endpoint hardware. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, booted with slab_nomerge, with a test module
that fills a struct mhi_ep_cntrl with stub callbacks and calls
mhi_ep_register_controller() with the N-th allocation made to fail
(fail-nth), for N = 1..151. Without this patch, each of the 4
registrations that fail while creating the third cache leaves one
mhi_ep_event_ring_el cache in /proc/slabinfo. With this patch, 6
registrations fail at that step and no cache is left. Not tested with a
real endpoint controller.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 62210a26cd4f ("bus: mhi: ep: Use slab allocator where applicable")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bus/mhi/ep/main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
index 4be20c368536..f84e409e75e0 100644
--- a/drivers/bus/mhi/ep/main.c
+++ b/drivers/bus/mhi/ep/main.c
@@ -1587,10 +1587,10 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
 	destroy_workqueue(mhi_cntrl->wq);
 err_destroy_ring_item_cache:
 	kmem_cache_destroy(mhi_cntrl->ring_item_cache);
-err_destroy_ev_ring_el_cache:
-	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
 err_destroy_tre_buf_cache:
 	kmem_cache_destroy(mhi_cntrl->tre_buf_cache);
+err_destroy_ev_ring_el_cache:
+	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
 err_free_cmd:
 	kfree(mhi_cntrl->mhi_cmd);
 err_free_ch:

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0


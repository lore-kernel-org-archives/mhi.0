Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796186632;
	b=h7Vq9abxQF/mOeuWi0e9W3vUzKaxg2Rw5VrrBtNZ4nJc0o0y7IMVJH5uvgpAjgEkqg+a
	 J3lHbhSpNyXyyLGOKpGpJ5dAw3FyfT6oaunAQ3Qxku+iLQmpWFkUgZx2ghc5GwfiAwlyY
	 3mTwDWVQ3UvjulM3sdvFMquhDt3VdsV2sQ/g6WoqKHQ6zUHbNi195+ZyGkJcwOU08Hql8
	 0rYL5PBI2DxktJxaJouO0xY2RABaTi6jfiO45diTYJ5dTabPcY8nc5eNqjHqwan8wlpvl
	 ZF741jVPqZYRr8Ip1rukFHFtDOmHoPS4snBu5YEFffZ2WxCij88dyf47aChVIdVfwvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186632;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Rg8T65aaWKME1yj4rO7MmnN4zSEH3x2O8V4bY4Z+emw=;
	b=lDYnentlJLOtLmiOgrrKqhxfQODidJY3xifTKOaJ10gs0PsMd/2noQTw3t1YdWseeyij
	 mfsLY7CLiR0zeiIOuRVdgRiFnPAq9i8VUTnrZM4Eo9kbHswyPyc388gSAsa7LrR4mRV56
	 HcaKb9ohfxCZEkMlwtUXtb99UUr87RI286JHBZLwQCIpDRHNh/5bhELVlZjXfIGpMpDY3
	 NUrW3bkH9gz2W+w9c5R0hKnOLGNp8RO3cB/tHpEc8Zm29oKP0IQgG1su8VYH57LjdvLAp
	 Cln0zYbVA2dcMjoUmqy7UvZyBXIDMW+saT/3GnryrUK/YE8Q0JlQjgXdqcKctcMp1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faGVrUWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3443C606A31A;
	Wed,  2 Dec 2026 04:43:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faGVrUWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45101F00893;
	Wed,  2 Dec 2026 04:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796186631;
	bh=Rg8T65aaWKME1yj4rO7MmnN4zSEH3x2O8V4bY4Z+emw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=faGVrUWLoyLImYSRLAfAvdD1GYxQVvm+qoS0M10pWAqcgIFgFSu+3JJ1r/D7HLUSP
	 idjVjvGIQ184Us92iYsw6L+8pffRK/wFKrX4TTeIjpmOsU54C1E2kqw8cVjdvdl7Wv
	 QoanlKDpxDGt32H67Vg7Tnsv6UH07WpMy+EPfThU9Yf94De6ckq08L7GqNTgtjzP01
	 iJgbozYmDxhye2HNd606doVw/xiO/degchr4jnyVASip+HU5lzPx96/YGMvczTua0J
	 P6CMEILupHN/Y1xX7HL2L3PBXe5WCnnsLPr3hKSOjz18ibuPxdfum2GcaAjvGxj7Pm
	 /5FFZgc+XSwgA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ian Rogers <irogers@google.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
In-Reply-To: <20261119170424.1512172-1-irogers@google.com>
References: <20261119170424.1512172-1-irogers@google.com>
Subject: Re: [PATCH] bus: mhi: host: Fix uninitialized status handling on
 BHI/BHIe read errors
Message-Id: <179618662832.208030.12486153881998037604.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:13:48 +0530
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


On Thu, 19 Nov 2026 09:04:24 -0800, Ian Rogers wrote:
> mhi_download_rddm_image(), mhi_fw_load_bhie(), and mhi_fw_load_bhi()
> poll BHI/BHIe status registers inside wait_event_timeout() using:
> 
>   mhi_read_reg_field(..., &status) || status
> 
> When mhi_read_reg_field() returns a non-zero error code before ever
> writing *out, the short-circuit OR wakes wait_event_timeout() with a
> positive return value while leaving status uninitialized on the stack:
> 
> [...]

Applied, thanks!

[1/1] bus: mhi: host: Fix uninitialized status handling on BHI/BHIe read errors
      commit: ca50a63977d2f3441ed6d759e2730be5b9c30857

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



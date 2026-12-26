Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285652;
	b=mHSLztzolYYpjpyTCOAa+nN0Xf+EWWmZBDWgxOPNIEepOL7/6ILAhjbH2NIzx5uRbMxp
	 TWeYYz8WtaRir31cioHv7nmH1aNpNaI8ANObnjRsw/2Eu2xSUOHzHZJFo2T9/iNvXtA7J
	 0s/P7zc9kUWajjdqPlVKfZ+L29BU5kwcgPwImbMyI9pfj5c8B4FLMwm3MWXV9mSGqrMYR
	 5gHqUX3lxr9KfgbUUwpbA1Xbi1d3w4dVz/AoWGiWihWe33y72iZ5PbuXcSF2u5Aq/ve1b
	 NoLQDoYVBRBj3BjpfiScGfUm0wQ2qRsoSFAawt1V0X18gCUD6LB59Wj6rfRoLU3yzqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285652;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=LtLD8HNMfOqKd9I+g8Ucpz1lfjVL900ZiiBFB9yabx0=;
	b=p1QegqSjekDlYtpl7EVOVbV0VGHyEnT+IgPPOjp5fkorgNZO6v6iDc0Jqi2YT9t3kTXz
	 kRYZNzATk02cktKf3ToH+2VDpLwTKBK88WvT5NVmwEvBalf+phU9RhGNSTrpFtjVi+sF9
	 L+2BsWTPGUDHlcby+qz6CIfphRhYUS14l5joCyWSET8tz0I7WNaATWaVnLrYTzmlSHrmK
	 uGNieaxAlBHybVyJl/RVVqThkH/AM1mUYh0ZxeWRFhe3IbG/KFgtzFC2Snuy3m9KemrxD
	 LQnkD+vhrAjRfbQX424aUPkiw5KX6ajyqmx1VYUQ7oAYMJESGkd6D0UcHuqxUPxjD5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGcJcXWl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C5F606A31A;
	Sat, 26 Dec 2026 11:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MGcJcXWl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285652;
	b=prOEr26CtXQgHjouSzvFgYEGMm0kV68FaHj0XLn87SI8174rz9BPU8nMEDH//DL5JiEv
	 ox1yjkY5IMgqftejR7SNu3bfpDfRBsiLmz02/9e633lPM+CUbU5CxydjHrC5Z5ZQ8ythm
	 craEKtE8KZcUr6TXcbwO0iXqi1FzL8E3k91kczvSwVeOGgvGeHCGUl2hkCeyPEFq7OW5s
	 YI4xJBZts3k9rxI3g5/i7ycjZTVZwwt85URrzS+ZrgjGs1b1hOhYnfDycmmdDe03y9IZR
	 O4kZwoZxThC352TFifJVgTzNT8yua2ZEatjNs8tLY5PoZ8bd6XqcSly+9YI5MyIoHMA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285652;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=LtLD8HNMfOqKd9I+g8Ucpz1lfjVL900ZiiBFB9yabx0=;
	b=Oy4sI2uEvbek0spggMHctvD7n3J6dX3CLR0/4Uiovz3Q/wQIhJ2i9+wiTGNbOUmCfCvJ
	 7EU9lq+WfYbqUq+Gq/ov9D+meYUmpduaA03x7UmE1kTbjoY2EZuCitoHNSgtuosV6vmXj
	 qyneu5QPmdcAkogIvzkhmnPYbKcuYX5L0yVDBSRZDUWIw25SP128vNbDJUcsGv1sxAF3k
	 FYqX3y2dnD8y9BMNZmVSPsy0DS/MJLiMvcSh86xhSl9tQVWhIPSwPJwuB7MZeOHP5N9vV
	 xRnlsfbYLr7Iat78ElPNCxBf18tRu0OW0LV7SY3aXOsxFdOloX2RcewGcoy0CDWp6rA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFDE71F000E4;
	Sat, 26 Dec 2026 11:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285652;
	bh=LtLD8HNMfOqKd9I+g8Ucpz1lfjVL900ZiiBFB9yabx0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MGcJcXWl09lfKfvZNhX2k91z91MAxM7531HWCMYkt3C0CO5Y/H0C53XlSK7tGTIBz
	 0+/YRc9zG9jF9R4K3EBX6zdw60/7rBSK6oZxGwnoeBCZ0/nejSUnmP68z8Sm4NygzH
	 5d5RoXcu5gn6ReKbYtHVtDeZd/Q4d3I85j7RNTVNpBtKKM6cAiCCnogWcscgbgV6Uc
	 /Ufr8U2Ts0RiPUXuCNzRc9J2XnllWB2Kud8g3ayRCkPCa5M8ZFWuk5Vwomcl7wI9cr
	 mnBBzq/rM7Tp5eLcImWqHJcXZ8IsKyDt/xtf3qdWVzzn9yaKjk7uVuQXfNL5MxYodO
	 K+YIbjzo+9t9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C22B57BF9;
	Sat, 26 Dec 2026 11:47:31 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/3] bus: mhi: host: Harden channel, event ring, and
 doorbell bounds checks
Date: Sat, 26 Dec 2026 11:47:30 +0000
Message-Id: <20261226-bus-mhi-host-bounds-v1-0-d08d61eb9237@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6DIBQFt2Lud0kQEYxbafzgcak0UVsuNE2Me
 y+t/ZxkzpwdCFNEgrHZIeErUtzWCu2lATeb9YYs+soguFCtEIrZQmyZI5s3ysxuZfXE+CCkM6H
 vlLZQl4+EIb5/1et0MhV7R5e/qb+R8FnqXT41sIaQuW1ZYh4b7oR1GrUOg5H1t/fKm04bLodKA
 bX30qKQMB3HB4R0/I/DAAAA
X-Change-ID: 20261226-bus-mhi-host-bounds-0824caf5367b
To: mani@kernel.org
Cc: linux-kernel@vger.kernel.org, jeff.hugo@oss.qualcomm.com, 
 linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285650; l=1574;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=dw8XDFEmPpJY1FvowN7uKBJqP6kLTYIgkOWbcraVKtw=;
 b=K3hrj3HExbrwGVXl5wn9y/9sfmpvSS3Xv322nEG5NQvQs/NFfUqoW6iP+ue8rQskcpiuIV0a2
 j7lL4lRJJOYC9/6kaL0QhQiem5IxqCxCKL0QT4jNtq8qq7GcOQEO72v
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

This 3-patch series hardens MHI host configuration and doorbell offset
validation against invalid controller configurations and malformed MMIO
offsets:

1. Reject zero or negative event ring counts in parse_ev_cfg() and
   validate ch_cfg->event_ring < config->num_events in parse_ch_cfg().
2. Fix CHDBOFF and ERDBOFF bounds checks in mhi_init_mmio() (prevent
   unsigned underflow, include the wake doorbell slot and max_chan
   beyond 127, allow exact-fit offsets, prevent 32-bit multiplication
   overflow, and avoid u32 val += 8 wraparound in both doorbell loops).
3. Validate CHDBOFF in mhi_pci_generic_edl_trigger() before writing the
   EDL doorbell register.

All four in-tree MHI controller configurations (pci_generic, ath11k,
ath12k/wifi7, and qaic) satisfy the tightened checks.

Testing:
- Compile-tested only on v7.4-rc7 (arm64 W=1 KCFLAGS=-Werror). Not
  runtime-tested against malformed configurations or doorbell offsets.

---
Jiang Tianyou (3):
      bus: mhi: host: Validate channel event ring indices and count
      bus: mhi: host: Fix doorbell offset bounds checks in mhi_init_mmio()
      bus: mhi: pci_generic: Validate CHDBOFF before writing EDL doorbell

 drivers/bus/mhi/host/init.c        | 40 ++++++++++++++++++++++++++++----------
 drivers/bus/mhi/host/pci_generic.c | 10 ++++++++++
 2 files changed, 40 insertions(+), 10 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261226-bus-mhi-host-bounds-0824caf5367b

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



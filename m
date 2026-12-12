Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080917;
	b=WBmtrEtwF1QWIPuOiLNEpYPfLzNUZi7H/xSDRe8ZC9vu+fpv7dVMDvZO6CFzcFkznkLZ
	 4LGA+WbvSSJz2H7CvYc8iWS25g7IDXTnX7UPLJDxuKaP7Af3J/MPRmYyx8OeVvna41JMq
	 kWjyLjzLiqYMyAkuirgRpfu2wyRS2Qt/HS+1wRgtzNRdPLCIDXuIEh3qRqUpAlysLo5mN
	 8YLExDjsCDZrojf3aQSuE9G4CWqV9mRhbbjLOZZr4DSRQ2jFP1IANlrYba7S8BlkICSgN
	 JVB2fFC1IjDl4DhZxL1ExGquQMGxEjg5JwpSVcEcf9wMWv/680PySmH7PZI3Ek0Borw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080917;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=EMK1m3D8Y+uKziIFVkEk0EqS19flgD7qj0imf0Y0nN8=;
	b=u2d236YD2xa/cxNKpenqoAFWG1PE6JMDXMbznQBI9tukb50uBKir0+rf3eurUcG3clJS
	 fQ4qZC66YRIEGsSvh6UBX079M4DzlaOJuBzeMz4Qfr3eOl93xVoup+upK5Fy+2Z6UPkKC
	 kw7o9cjJCf6zEFz9fP5vwKzoS5IKJaoWV5ldiRlqnfcR7vA1f4k+969tiQxkqesUeW8WE
	 Uo1vFLCtkcGA1Zu45VxZfCpxhqm9zLwGoUsca3dZ2rVg0ihtT9rTxOkrdyZLnImHAg4+U
	 o61pNZagrIhXGV8+FyDuoqXxBVZR7oRigN4ImWq1rcZ8h64Hj2iPLDru6gJwHGyHUyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDEOWLWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9C0606A325
	for <mhi@lists.linux.dev>; Sat, 12 Dec 2026 13:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bDEOWLWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3593B1F01562;
	Sat, 12 Dec 2026 13:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080917;
	bh=EMK1m3D8Y+uKziIFVkEk0EqS19flgD7qj0imf0Y0nN8=;
	h=Date:From:To:Cc:Subject;
	b=bDEOWLWL7r02jhvaOsfBsIzn/cusVL173ev85iRVt7oYrSqsPvvjfRx3+iLWK0ZF8
	 uJbd99LQV/34ViGl07E15myYp8BHUR8kOOxDduHrgWKuGk0MJMsnvGe3FBN3/Wtiqq
	 g+3MN7cP3lLSaIEKCtgS39E4CejxzrmodBZxEZdxlI06DYq7tLtUF6qdqC6h5hKwyd
	 qzojXfj9zlUtBeo0jOVCwOjcn8WfEt5BNc8PYzNGUPnuZuIwTh/WyAkgiEE0APcdsF
	 BIAwEMnYb1BH/2zrJDcFMlBXSONKzGcdhYLYXKidz/N3ldzoM3C9OjUjzrUegVVlnw
	 eIx4Wayz/q32w==
Date: Sat, 12 Dec 2026 18:38:27 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: gregkh@linuxfoundation.org
Cc: mhi@lists.linux.dev, Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Subject: [GIT PULL] MHI changes for v7.5
Message-ID: <ax1FgaCPeqLdZor7@debian>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mani/mhi.git tags/mhi-for-v7.5

for you to fetch changes up to 2e0e254f096341899320821cfac61cb0a2f1e0ea:

  bus: mhi: host: pci_generic: Use mhi_pm_suspend_force() for system suspend (2026-12-12 09:06:54 +0530)

----------------------------------------------------------------
MHI Host
--------

- Introduce mhi_pm_suspend_force() API that waits for pending packets to drain
  and ignores device WAKE counts instead of bailing out with -EBUSY. This API is
  used for system suspend in the pci_generic driver, so that a busy modem no
  longer aborts the entire system suspend on Qcom Glymur and Lenovo Thinkpad T16
  laptops

- Add a DMI based override config for the modem devices that don't work with
  the default configuration. Use it for SDX65 on Surface Pro 11 5G so that the
  modem binds to mhi_wwan_mbim driver instead of mhi_net

- Add support for the HP Snapdragon X72 5G modem found in HP Snapdragon X
  laptops

- Enlarge the generic Qualcomm IP_HW0 rings to 512 descriptors. At 128 the
  DL ring drained faster than mhi_net could refill it, resulting in the
  non-functioning of modem's hardware DL channels

- Disable doorbell burst mode on the Quectel RM500Q-AE hardware channels to
  fix a downlink stall under sustained multi-stream load

- Update the default autosuspend_delay_ms to 5000ms, as the old default was
  not always enough to handle the last wake event

- Avoid graceful power down in the pci_generic driver when the PCI device is
  disconnected, to stop the register accesses from flooding dmesg with AER
  completion timeouts on hotplug removal

- Fix uninitialized status handling on BHI/BHIe read errors, where the
  short-circuit poll condition could make firmware load report success
  after failing to read the status register

- Shut down the health check timer before cancelling recovery_work in the
  pci_generic driver, as the worker could otherwise rearm it and let it fire
  after the controller was released

MHI Endpoint
------------

- Cancel reset_work during controller teardown, as the worker is queued on
  the system workqueue and could run after the controller state was freed

----------------------------------------------------------------
Haipeng Lin (1):
      bus: mhi: host: pci_generic: Add override config for generic SDX65

Ian Rogers (1):
      bus: mhi: host: Fix uninitialized status handling on BHI/BHIe read errors

Jiale Yao (1):
      bus: mhi: ep: cancel reset work during controller teardown

Juerg Haefliger (1):
      bus: mhi: host: pci_generic: Add HP Snapdragon X72 5G modem support

Krishna Chaitanya Chundru (1):
      bus: mhi: host: pci_generic: Avoid graceful power down when device is disconnected

Manivannan Sadhasivam (2):
      bus: mhi: host: Add mhi_pm_suspend_force() API
      bus: mhi: host: pci_generic: Use mhi_pm_suspend_force() for system suspend

Muhammad Huda Nugroho (1):
      bus: mhi: host: pci_generic: Enlarge the generic Qualcomm IP_HW0 rings to 512

Myeonghun Pak (1):
      bus: mhi: host: pci_generic: Shut down the health check timer on removal

Slark Xiao (1):
      bus: mhi: host: pci_generic: Update the default autosuspend_delay_ms as 5000ms

Steve Meek (1):
      bus: mhi: host: pci_generic: Disable doorbell burst mode for Quectel RM500Q-AE

 drivers/bus/mhi/ep/main.c          |   1 +
 drivers/bus/mhi/host/boot.c        |  11 ++++++----
 drivers/bus/mhi/host/internal.h    |   3 +++
 drivers/bus/mhi/host/pci_generic.c | 162 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++----------
 drivers/bus/mhi/host/pm.c          |  38 +++++++++++++++++++++++++++------
 include/linux/mhi.h                |  14 ++++++++++++
 6 files changed, 208 insertions(+), 21 deletions(-)

-- 
மணிவண்ணன் சதாசிவம்

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219397;
	b=y9pWvt50FDrdmyAmtSB/VfAFudPQgZCsiIpbqhNRdf8Rpzpmuwaup5yKQpMFz+3HCzdr
	 7Kr6YGNTC5LrP6FzdWRTb2wrl9ffzONszcjI5Waq3GyFHdUdw02AS//CLCUA2NMyF6xPk
	 8RoVV4KI0kEv9ljiEo1nI+zIEisQLIr3N3UqiQSqWrF79gQzJT/Y8yppNrum6MjtUuoZs
	 nJZEvZFy0M+hpxeuawB+eZoIYAeU7puNFFwiqqjzVOZ0OVcLIMPWwCvPiR+y7JdRDDju0
	 kiaZujfWZ9EsweVtJjgTSRVqTOxd+Ch12NTt1PiQagwzIXC5ZR9UhKL8BEtH6OzsoEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219397;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=suXFM8+EeHeGkSOU2XdMs6B1zI/B8zXBoCG4HV/a+Es=;
	b=oEDD+Qgdz/dTl++b9wKl+fZlCQpqCdy9WaICdN6WlG+mL4ImmBVcuiVJu7IKYkAo/C7S
	 Cqbwk8C/4SIJXtbhWekp2mArH2jFE1DEKP0YoruR7cP16isRB/emlzfHEsWwMbie2YNlp
	 K79Nz76eVddVrE85yZt2k8rYoUWkpk/MMvhq+n6Wm10qnMCExGDj+lNPffDln6wekveDu
	 +jr3O8IU+oSCFOXJMtyAQMKCu8sUGlLig93Rfc7SwvbhfemWyJ38ZC8qX8IFoW2knC85+
	 BuQ8hZuxX+YWXPkt1LS1++kYKxy7yfO+0zHRlF6yInTW91oUJilX2OPjyQc84nKYskA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W0NLGV+O;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816DE606A327
	for <mhi@lists.linux.dev>; Mon, 14 Dec 2026 03:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816DE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=W0NLGV+O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=suXFM8+EeHeGkSOU2XdMs6B1zI/B8zXBoCG4HV/a+Es=;
	b=W0NLGV+OiPQyRcqmA1789xl9qPhkReAqffiSyxC6+tLFvN0ocg376PU0HWtEQX
	VHnsdcKzy6vZzG/0/wyVWzFz7U4byrxRKbJi9L88cjhTPeYn39LF3RtJQUIv0u7G
	btHCiyj1W6aM/Lo1AVQZ+6yzEYUJJ5b+dyHZYLZuZNaPY=
Received: from GHT-5854251031.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgBXmyspZB9rsGlXLw--.53582S2;
	Mon, 14 Dec 2026 11:36:10 +0800 (CST)
From: Wanquan Zhong <zwq2226404116@163.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Wanquan Zhong <zwq2226404116@163.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Sergey Ryazanov <ryazanov.s.a@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH v9 1/2] bus: mhi: pci_generic: add Rolling Wireless RW135R-GL and RW151 support
Date: Mon, 14 Dec 2026 11:36:06 +0800
Message-ID: <20261214033606.2230-1-zwq2226404116@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179704764848.3231.3739526086539040596.b4-reply@b4>
References: <cover.1796868087.git.zwq2226404116@163.com> <a76e20e604d3a1078083b10659089bf988ed6576.1796868087.git.zwq2226404116@163.com> <179704764848.3231.3739526086539040596.b4-reply@b4>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgBXmyspZB9rsGlXLw--.53582S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr13tr18WF15uF4ftry8AFb_yoW8JFy3pF
	W3JwsYyw4DGw18u3WkX348ZwnYvws5CayDJ39YgryI9w15JFyrGF48KF1UJr13t3s7Wr4j
	vayq9a4rCa9xA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUtOzsUUUUU=
X-CM-SenderInfo: h2ztjjaswuikqrrwqiywtou0bp/xtbC9ArFHWsfZConmQAA3i

On Sat, Dec 12, 2026 at 09:24:08AM +0530, Manivannan Sadhasivam wrote:
> Why are you matching against all sub-Device IDs? Just use explicit IDs.

Hi Mani,

Thanks for the review.

For PCI_DEVICE_SUB(..., PCI_VENDOR_ID_ROLLING_WIRELESS, PCI_ANY_ID) on
QCOM 0x011a / 0x0309: we use PCI_ANY_ID for Rolling subvendor 0x2099 only
when the MHI channel/event layout matches the existing MBIM SKUs. New
Rolling modules under the same PID that reuse that layout can then bind
without another pci_generic ID-table patch. SKUs with a different layout
(e.g. 2099:1502 QMI) stay on an explicit entry listed before the wildcard.

This follows the same pattern as the Foxconn T99W696 entry in this file.
If you prefer explicit subdevice IDs for every Rolling SKU anyway, we can
list them in v10 — please let us know.

On Loic's v8 comments (for the next revision):

1) Merge modem_rolling_rw135r_config and modem_rolling_rw151_config into
   one shared controller config (only EDL path / mhi_pci_dev_info differ).

2) Keep mhi_rolling_rw151_sp_events separate from mhi_rolling_generic_events
   even though they match today, so future SP-only event tweaks do not
   affect MBIM SKUs.

3) Use PCI_VENDOR_ID_ROLLING_WIRELESS in the PCI ID table instead of 0x2099.

Thanks,
Wanquan Zhong


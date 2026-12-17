Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=xyGcsiMETT52WBXE+rvP+0nlVH5V9+CpjM8snZxk2wYJ/zwtEHovSLu5NheLzS2aprYC
	 nFHWJ2C1YEpO572kV468p99bB7Goe7O3myA8wu1g84Pgt2llrkQLJfdMc19uVeXFF9Xi7
	 KTlyuKc5Nh6Fq6FnlyJj6SMSSkvcVfuA6QBx3hPuN0gT+QGiYV5hcy+HyHbKSdNjx4Wz2
	 RODZehdxtJCMmfRCBTMp42MPeV1l8+oe08SXBfIdh3k1Ouj5ccW2BJhMgD0skDqttYqHs
	 tOJNpRxxtdWsgO3ku0cTyLAY4U+7bYzjjFhG4IsyRTbIYDUo7WywPwXL7rqRHIKBd+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=Z6btg3RWa6v7KLo5UvV1VocWqfkUGeqjhIy3qjynlWiBy9U0SnApmJbCL01Ihp9AD8t6
	 YzOyAlnONOjo6N+3LpvblsjuvCOqc1SQqXIWtlTfLWONNwFrRbYX8POM2BK4cjTAOmGbb
	 D8Ta4sp92PL08O8iAp75pn4h2I0C86jboJ2E/9TqcOnZaFa4qag07rVeIZFHgxul7qRhD
	 sf4UhEZaIra/3UcxqM0DvRhuBgRXXRfgtt+z9yr247+jPybY3hXIC2avm+qL4rMUqfPR6
	 4x58S8mxBI3dcgUblzC6HdvLfG+L+PWDAt2+UhBIODGGzh+HoT/iXtAMKLPS0s99jmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsAKA8v3;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7FF1606A334
	for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7FF1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsAKA8v3
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so320982f8f.3
        for <mhi@lists.linux.dev>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=FsAKA8v3Qofdja6ubsmrWjeStD4lugmm7A1YsBTCVr9DgzmqhV7u7Fy3zRMHEydDZG
         3U6C06rCjZ2uYBF4CRegp7GTrgNE9yVQ9m1Y20rYmcTC9RHX0AuEGU77q7lj+RxB3/KZ
         xam+h1Hcc+tRTULgK9LdTj9fvl6gclPSgG7xQqJ4+7EiqKLA2Sa0AkvhYyvr987XNJQd
         JLCD0kfYw4Z9n+7832Q5VM3OvSIdLpfhEbmFcOCWTjM0WKADqCfD24/cuilnMasvqADo
         /TV+Bl7TPUajcGNJF4X2JJQld4gex1BReuHZGzjXnXxNYu/4A9Jv3sRSmDEiRO+E1BoT
         hy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=sFzO9Vp1UO3kpOpT3gLxfO/13tHaUxVJzHBYenVwu6RbJTrFChMefYcVdXNjAyJtBN
         P7+IfxgpK9cKkhlsPBe5qZw63vT8YP4Qxe8S+ub8oAaC725ROYPSBXYDZtaUmDo5SSQG
         VsvNMub1HmAzts/yDgpwt0msKn8hVqoVeJQjyuiGjV0pKUC8bQpKK7lcPIIOEr8BA4Rx
         aWlQuVD2v/K+8VlXRLnuZKIl8AaWXhacuEkRNwVmN8w4c4upuGLNTK0gx3wznBpiILfl
         tVxWuCA1ySZLtUs/K2bixUMH6NYGawMy3SLcq6PbG4ipK3BBbMnkN5k6DRniH9wZm5/i
         pXKQ==
X-Forwarded-Encrypted: i=1; AL+hErE407ZhGBxT1dm3qJmYoqt0Up2XAd+/HxkayJ6wWcOb5kTnbpgvvzW6oZZQoqTZeK0YMQA=@lists.linux.dev
X-Gm-Message-State: AB4q+uEEJpo1W3Gl8M0tt7BWwzreah8hNibJtqZ+JAEmCY3bUKteWr+a
	xGD1fiXvhgEwYg0wT5XUM0rsPNRh2iG0yRf6MFxn9nIJ3uyOfL3X0+kq
X-Gm-Gg: AZFdTZfIh0Y2z7hsU27J3ThWb4GKIuBq+vlxxwKPCTLDYIjEqPzEJ+AaiwAoXMJ2m6c
	4f342CI1qyWJ+KgXZNQ6xrvZNotpTFWg3NOqlbrpi7X+nHt0bI9vs1+TFAhnKH9HXpwQFWa0LXC
	6PSpF6ghZsU6iWx5SRh6PG0XX7z4V6BnjpIbIzxHK4R1CEG3HsMMqfC8zBajLFDj8uHhYsxShPn
	y4es/Z/riY7Fl6LPqob50IRZ/Qxhh7Gw/d6mrS9uuHZQ8ihe/CzjmiAmY24fqvlYtlgpl2MlVni
	pGWSf/WZGsGVZfpc/PBpphZcYzAScQ7lTOYYlJhcIP0ZLbwXRAaWqtdrQeN06RyVtlj398Xr19J
	oHlBa4TgnosD9d3RUln4KvBztrz1Q0LG0CNxAPfZulgctmP3hh1CvVDtp4OEDsAm1rvhouf2y5+
	bl/2xkxPOBz1I5qaxhkOE85fgydyw110uynIesDmtM0dgD+eJ85B0+x1IcVYafx/oMfhSfMpb4U
	79W2kcNjPkJZrFYjyLKmH9oZ6JNMnpmi0EDOaxrbNwuhqfRY65AZ/5jyXOfX+sQAA9WXvE8WFUg
	6lv6b2xzMXSV2m7k7hHMscjdz3CeOR/BdwVsQyPbr8xHUz95C9LWBRG2rgvn3gkd2LwpCOu5Ych
	ZOZGMmBEA+Rrks2108Q/Kj0KDw77JqcUI7I92VV1x+fBtky8iwNISzIeinxoCrGu8oaWPhR4xVB
	WU3n+azr6yV3yTtw==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter


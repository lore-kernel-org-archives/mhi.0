Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112314;
	b=b7CTzTaK9EP0X1zVqaaoSRXTF2qp0Pdhjb7sDewDZcOSlBTM6LMAfV5zfmPfoGHbc5HB
	 teLs7lcq64VCfoHHwq5a3pWnFf6cf2smMQZLw+/6XX7GS7gsv+mPa7+4UOHfolONYDTzb
	 6Z8FsOPw+opp7kKjs0hvAVAWfddGtl9XxvI47auMs38GzZprovyVKSVENzp9SLJS7/lvO
	 aD3N1fjlxly8jBjQMc2CzCPLYIZ38EDSB8Gwaqe5BDDEaca0u4nHy7mfsCkA4976M0fdO
	 MUUb8/AaMr7dP1aGWvYtBpVQDQbc2x/jKgAVHeZBt307veuEv1aFprTE4AQT0YFqn3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112314;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=;
	b=M7y/gIOizu5LBJDb30+74ArIgZZ8oIHBw6SvLz1Dj0xbS7VXCS3855n33caQtTI6x+zE
	 xbqz5+AQwfUc6v8lvJFr6OmbtXVPW+K/i8dja/U7lfi9YRKNX0ukvrLSYuPfiVYZe+QJE
	 GRaMW1F/wxCEbnOytaJQu/uauUAF2jIO9B7Ywl9CCgblhbIUHGw+e2wqIkbuIJWdBvCt2
	 SMzbwngfx/44cG2bzUqQjV6FoHEPCuT6t0ppio4WRg57pTJ3gqlbLaweiWKYAWWaBKr18
	 u9WVj8YRdlgVcYJkh7yPeJTJBlVCSmEgCYFjw1uDvM0HJHeq9G8sHhh88znWzlDZwew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6Ni9nH5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhcimzLw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0794B606A31D
	for <mhi@lists.linux.dev>; Sat, 12 Dec 2026 21:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0794B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6Ni9nH5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QhcimzLw
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbm1E1651242
	for <mhi@lists.linux.dev>; Sat, 12 Dec 2026 21:51:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=; b=B6Ni9nH5PGaSBbqF
	BjkRSgSOOqVW3HioV/q/TRdLlqXjuR528TOhHm0yHQiFQtDcbJqGzTu8UAHZMdy5
	aX3Yvu98xCOgae+ryEXeZvp/X+jDdaXVZF7NyFFOoVyKo+gIC85RwSL/JJ5/TbKG
	cthPSH0+c0vr4JbKoHtyVzlr4SAtFMnZCkg8DgrExYn5LKxvVJCCDj+Fw/PGiSuk
	nNqxOXn2NcAEOpH62QcVQJPy6uF+6aPBxP8uXBhVPXbaq62h10/yrm7Q5ncSBC4V
	vHkCFgRW3lxXZgUHykFLykoDuor2kMESQd33cvxBe7w7cuqYeuoq8Qi3haM2yhhu
	u3WWAw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk61g1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <mhi@lists.linux.dev>; Sat, 12 Dec 2026 21:51:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so2758679eec.0
        for <mhi@lists.linux.dev>; Sat, 12 Dec 2026 13:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797112312; x=1797717112; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=;
        b=QhcimzLwO/vDLmaSossW60UQboSG0SErDIR6pkhKeq12BR41CNz/QuHGSbMMwVY7xn
         d7v6lgnOfEnUrRPEY7IXpn9cNscvL/pF7cba+SKTsf4Jw8V/TPByW1UwW8eyeLURcsCI
         qD8k7YOZDfrS19cE/4tlAmYjXn/1f7BFs6raZK+HyQOw8QkMiHAp9+2XCHQQA9qvsXGJ
         omlOxVCQMVThPIZb/XbFbd/r3HZN7UML3/zZ76mAPh5oMcpxx7gOK7yMjV4ddPsbSwgq
         sTfCNgRMsA4I6oM+mQxK51RrTr51I3eDOlxKsBDCmkbSASTg8m3Uz82sbXDb6Sx7v03N
         FplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112312; x=1797717112;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3Um4nofVKV8rh00vKzCMQSjjCKzWN58pCDOT4OjIbo=;
        b=WyKWM6f6MjXQmqaNfXM3nGmdSXuxA0Ak7thFi3y6Z3woaScm8eXYzJPxHCyR9c2RVJ
         QU/Mm+RpYLFW6zdhPq9gy9d33O2yCGmyTF+kgzqKaJMoyILX8eJJk6PpYiqsdaA/j2oi
         o5lSIvnhWYfYS3s3SWPzHflUEB/2HaAViKB9i61vbKyuEe8KyfL/hsHiZPcoxzf+An0J
         6ySoW7QYZS4Wrc55nPzpCnf9hybKtsBHEKouUcGJ22LBX6C2szu0fSfaupJb4L6QoO9X
         NRi+8lPgPb8NykZvHmOq+OAa37CEx6NwH0zUG9rcB3ffIPVahf8Gyroe/WYgMJ078vMX
         6r8g==
X-Forwarded-Encrypted: i=1; AL+hErHGE9oGiSK2BOHZpiH5v/Wimp2Yprq1v+AYaoLrPAkEbP+FcwSBGlibTHdVdNl9kOlLRFI=@lists.linux.dev
X-Gm-Message-State: APuU4Z/n/obaK0e/m61xeqKK+SmgyepyvZ/eLEbPoRWtSUzhm38bbun+
	NyTBnVCR7xvLBXl7DZ6srOL/1ws1JMYMC7AQOu0IjXGHn746I3xQJyAivvcRJsrBmuO/wON7wTw
	xcJmzHjnpeEtp5nScydrU5cwRjwSBnBwl9Is3Waxrhn1xUZwGoyOG01Y=
X-Gm-Gg: AZFdTZd5A+QHw+DHRrKJTAqCFYabJmGcVHdjtUKjIS11ClB6lQqfsA2ERs9dEo6Ylnm
	uBsCcfxaxhc/52kGzBawrVjlBhF+GxL+kF0DZ7FNph8bvp34gk2cfzXu0D89OtuExeOfobrdImc
	y5DYBL4FVLV2iEXcF00A72SRcgF5hcl/u39B5EQEfMwUsyEBUZRunxktLEBV0mXDuVo43MxjJol
	BV3/C3fyuNCjjeUzNGAX6kOs02H1oKpkhUNw8+9YbPwBN3IJRmO2gjmOk5qpU+z2KX2M4L3meUl
	b/A4XNSZX3uHYhwM006fAey82rZ1WA/I3+pDNFqqDTHSm3h6vxbQkUPW6t5PjaeD3dHKjYHsWVY
	pB8XcansDG/aDUHrEzawn/pGUHI5OVoonYUpdv8opoK+KLChFDA5fWNuYOOZgZ5NqxZnCO+jGyj
	G9S1e2eLnPU0TeXmWVDSp5lU0=
X-Received: by 2002:a05:7022:b055:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b625341dd1mr1270594c88.26.1797112311769;
        Sat, 12 Dec 2026 13:51:51 -0800 (PST)
X-Received: by 2002:a05:7022:b055:10b0:14a:8df8:56c5 with SMTP id a92af1059eb24-1b625341dd1mr1270575c88.26.1797112311222;
        Sat, 12 Dec 2026 13:51:51 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm8962339c88.10.2026.12.12.13.51.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:51:50 -0800 (PST)
Message-ID: <cfce324d-76b2-40ba-b41d-a48ae3dbf824@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:51:49 -0700
X-Mailing-List: mhi@lists.linux.dev
List-Id: <mhi.lists.linux.dev>
List-Post: <mailto:mhi@lists.linux.dev>
List-Help: <mailto:mhi+help@lists.linux.dev>
List-Subscribe: <mailto:mhi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mhi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mhi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] bus: mhi: ep: clients: loopback: fix double free on
 multi-TRE DL buffers
To: Lucas Poupeau <dankdown10256.dev@gmail.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org
References: <20261209094827.54446-1-dankdown10256.dev@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261209094827.54446-1-dankdown10256.dev@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfXzLWoYWeBdi3t
 Yt5v8RfxvIQ+iJJxVoQl/I8QJLR+3oChJ94DolEmt1GlirXXhXUEIOyEw4Zatd5SG3GwVymuFel
 3lKPAI25dsPf1Hh4+OUoTNoChbtGBicIRN2iiX5IkJfyRjxk5uY4xiQYDbgjUZVzc0vnadO31WW
 KbE5T5z4TWKgKeBh64EnSVaFzxTwVQv9q6kd6Ugkl1b5K/zMGqr6JxGg1Zd8yvZg6t7wbbvanP8
 saAl5cIYEQHKZN8NVuhx1QOQeQ3YSHk7MS/aibWaaAOZ2bk/obxYSL23VIIn+eWQncZIzZDEvW0
 UrmD48ZavxakaHw612nCFZRIdvYk94bDjqWSVyZ7aZ0igeCz9HI65uloLQ6Twv5OX6g3WYWKlCX
 L/53RNBaCKmZKeZI1gU+SirQ8/LLr0CALGjuGCbSt50YV4A8j9msyIaP1wKfAMYXtrd9h66cUFP
 BM9o/4xkMGQ8EiI4+rQ==
X-Proofpoint-GUID: HJz7Th7nUeyHQPIPSXO7He2XqMk6i1uJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfX4YgnmmSZvlhR
 x3zVLe3AM/4y/pGWlKr9roqvtE647uTQJHQuCygobV6/5AG+Ni5dhuBjetvekjBhrUUduY9UZgb
 VtEZ0oD2IKauFFIbo5mOXvUcYKHxCsA=
X-Proofpoint-ORIG-GUID: HJz7Th7nUeyHQPIPSXO7He2XqMk6i1uJ
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1dc1f8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=HyhCOzS-3OcrjAo7uegA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120087

On 12/9/2026 2:48 AM, Lucas Poupeau wrote:
> mhi_ep_queue_buf() splits a buffer across several host DL TREs when it
> does not fit in one, and the DL transfer callback then fires once per
> TRE, each time with the same buf_addr. This is documented in
> include/linux/mhi_ep.h.
> 
> The loopback driver frees buf_addr in every DL callback. When the host
> provides DL TREs smaller than the received UL data, the buffer is freed
> after the first chunk, the next chunk is then copied from freed memory,
> and the buffer is freed again. With the iATU path of pci-epf-mhi this
> happens synchronously and deterministically.
> 
> The same double free happens when mhi_ep_queue_buf() fails after some
> chunks were already sent: the completed chunks free the buffer from the
> callback and the work handler frees it again on the error path.
> 
> Track the number of bytes not yet completed in a small header placed in
> front of the data, and only free the buffer once all of them have been
> reported by the DL callback. Also ignore the disconnect notification,
> which carries no buffer.
> 
> This issue was found and the fix drafted by an AI assistant
> (Claude Opus 5.5). I reviewed the analysis and the changes.
> 
> Fixes: 0b1883ca75c0 ("bus: mhi: ep: clients: Add loopback driver for data path testing")
> Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>
Looks sane.

Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>

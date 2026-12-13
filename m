Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171829;
	b=4e0jSXOtU3Jc0+uxBwNv2LY8DmkkXE2EO9gJyuLjtJmGd0ZWZCLaPyJxyHH8Tt11hEh5
	 w+Crbg8qkyn/k2AXKWlsKU4XC168mVyX6UIIRapN7SEAUQu/ms3yzQIobQMo5ZWTPHw87
	 NtSb0WsdIwgw0+ueZce4fDqsDelYVa7G7yIbF/aFok/lC+1bU5xZKgZvLWr1yexoN/Clx
	 0FrEot1nB8jj2/iwYxpPKQJY2FhWf3C7ePah7/GCnWIuD/F4MjkocB0GB57AMUqEvPTwe
	 UZetGWzLy0WwO95EAxDc2FIo/m3leL7FjkcSZ+sPsMsyi3n84j7J4SxIN3Zs6KNOcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171829;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=15M08oHWyBQ1YiDVE7ZqQskiOXvEK6uwrPyku49vrNE=;
	b=JHUHJf8rtJ7H8Cih+cyWaOXt2cn4KMH+P0+z8yShw6KURWMivWr4HGeOm4ebqtyFMu/L
	 a5bFNjhcblRSm2wnNaFVjN2rHfcEkn6s10riosFz8dbmcOSjjCCXcAUMxF6LbgA9+bkSd
	 z5HnCC2LL8mf9IiAJKcZlfUdNvSvMEwLqRiP7NU3StGOfan31i3SjKZ0pGBQ6sRsVz6Pk
	 /NWA5gg3TT6eoXGhft0MnLne4WzS/MX+9Ge0tR+Yo01yLe0HSnTh4UGEvNljs2vEFK09o
	 VB+nTXTOONnVrITWyU+ms+I2Ajn8kh90UQa7cygyVCYyLyvyNnkxQEcRqTX0q34mAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=igjUhAQp;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C154606A31D;
	Sun, 13 Dec 2026 14:23:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C154606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=igjUhAQp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:MIME-Version:
	Reply-To:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=15M08oHWyBQ1YiDVE7ZqQskiOXvEK6uwrPyku49vrNE=; b=igjUhAQp4q01WvknI9F0/0SEdc
	pFtnHuB4S+ESSgubtuBtA5JA0cvkFASo0m3HAsv0xpMoiqa1cEh1D3tY8DrZn1IghLEYPlYwQal7Y
	wGjqhKpTK9Xgat4DkDYF08RxVoOr2KTDYZs3qKwjbJjV2o7StskG8d19dv8YdeQpFDv16iSItUUnB
	a3pNdjDiDIiW+SEzxZcZXwUx6zkOcGi2yymm1nlM7lcKXFnhmyECeOAlSpG6kuhZz2WS2qqaEjDuO
	ZNsvbY1+fZEhP/crA8+zqceCvy4ITmAYIKxfZuIkEkUQ+iNxOpYiaGrXrN+g/sgYrfDzugIW1OAez
	EWC/Crwg==;
Received: from [::1] (port=52170 helo=pf-012.whm.fr-par.scw.cloud)
	by pf-012.whm.fr-par.scw.cloud with esmtpa (Exim 4.100.3)
	(envelope-from <jeremy.jean@oss.cyber.gouv.fr>)
	id 1xckUN-00000002yaN-3Gs9;
	Sun, 13 Dec 2026 15:23:47 +0100
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 15:23:47 +0100
From: =?UTF-8?Q?J=C3=A9r=C3=A9my_Jean?= <jeremy.jean@oss.cyber.gouv.fr>
To: netdev-bot+sinfo@kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long
 <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] sctp: auth: discard packet after delayed AUTH failure
In-Reply-To: <179717176890.3294.15346488561782697472@kernel.org>
References: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <179717176890.3294.15346488561782697472@kernel.org>
User-Agent: Roundcube Webmail/1.7.7
Message-ID: <fd8090c8560f8eb0202f048a243588c4@oss.cyber.gouv.fr>
X-Sender: jeremy.jean@oss.cyber.gouv.fr
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On 2026-12-13 15:22, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel 
> messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

* Code inspection assisted by a LLM.
* Triggered in a reproducer.

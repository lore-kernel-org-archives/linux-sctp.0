Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571242;
	b=deKDllVi+f/AvpnAMBq1c3gjsIYomU0oLTID3We2WYNI0Qgut8q2fiXNuTj6h8Wa9+YP
	 XjwmdjneCOzaWGlghJMI5q7u2Bl9Bwl4ZcGXQ6m7GcHWO6q3MPtYs+hrlvakJ2OIoZfLc
	 D5xVCt0jAqZTfXMaknobpyU+axqv0AkEshsbuIB4vvLrHXU7QsQ4NPmCn3OtO6fP0xpKZ
	 YeLoGAWN8FDQSj6jiKyfB6BMrZ4zqqPGBivDAycUyHGKeu9yTirnp/AcJXNljaqSbLeCT
	 kFuVxANhpLEyrL6RM6bO/IC/1pKu22ClpzP9wgpL43GQFiGem5n1ycaG1fPnNgguLzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571242;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=QT/6Xga8iyadpnqGzOMjKgLwMhd3lKU0b1lsIic2jRI=;
	b=WcsN1oc9G8Uv+XwtlBDeDuFpy/wwMqvgQ/yT0Gw9p3PcwS++tr41iPnF68gphpYP38t6
	 JddSh7vS2o4szGbOjOI0J5v+yTyrSLI8DqDViR1hzqFwkzyZipMVETfDmZbNFCdnC+ow1
	 1Tco81wZxdHYFZ0LoHzmzMZ9C5+w3/HV92DjfL/BM/RUv/rUWrsCvSKr+xgiyGH9a3peA
	 VPHhG2iQ3Tlr5ydYmn4AlsrJQFujPZMfaTw2WuEqJFAyc0Q060DDBdS63ZkKKTzu9evis
	 7kwu6/9Bbj5a5utMnVQoG1q0lJ3FsWvhjJ+455odNDM0jn4dCq+QIelNg2vUQB92tmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=devling.xyz;
	spf=pass smtp.mailfrom=devling.xyz;
	dkim=pass header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=O7ti+hI7;
	arc=none smtp.remote-ip=136.175.108.157
Received: from mail-108-mta157.mxroute.com (mail-108-mta157.mxroute.com [136.175.108.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2558D606A31F
	for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 19:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2558D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=devling.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=devling.xyz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=devling.xyz header.i=@devling.xyz header.a=rsa-sha256 header.s=x header.b=O7ti+hI7
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta157.mxroute.com (ZoneMTA) with ESMTPSA id 1a2c3331788000b42b.00a
 for <linux-sctp@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 29 Dec 2026 19:07:15 +0000
X-Zone-Loop: d66d78eb0d98b1aa45527ae85bdd40060ae68a6f1fa4
Received: by filter007.mxroute.com (Postfix) id 4jzN4L3RmrzWZpD;
	Tue, 29 Dec 2026 19:07:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=devling.xyz
	; s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=QT/6Xga8iyadpnqGzOMjKgLwMhd3lKU0b1lsIic2jRI=; b=O7ti+h
	I7dC3mkmGTKIYJB/fdLWImSUDipggwTGHSKYd4naqHdQvMDBmX0AwlSp+PVCIM9p9tNwIMbe8+1MN
	f+TRkvDUFHZvMWGwQ53YFPNoyZtkqtD3RE0r90WSIk9PkGSSAlW8ARFlDlZxrYfUU8BHjwUsbvK7Q
	YHsK8Z6V0ZFxjyTO0D3pa62DJn5DPB4DZ0xt7KBE3H5wbHX/YDatosbjLnakEurl2agkSNgJGK4NR
	ap4MucNqIqY93LwAawVdH8rVZlD1TI2k8NyVPQvcQpSNPSc9kn+lGarHEDAkUx0Em6a+lDA9Xz1O/
	GsvxnMVksZ2MU6ZQzIu9cQ5JdpBg==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <valentin@devling.xyz>)
	id 1xicXR-000000085bv-0Gzv;
	Tue, 29 Dec 2026 20:07:13 +0100
From: Valentin D'Emmanuele <valentin@devling.xyz>
To: Austin Schuh <austin.linux@gmail.com>
Cc: netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association shuts down
Date: Tue, 29 Dec 2026 20:06:58 +0100
Message-ID: <20261229190659.1148077-1-valentin@devling.xyz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABsbf=G6JEpM_BWFj6p_xg74QJEb2M+45NZ3OYPJo=MdSo2xTw@mail.gmail.com>
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-4-valentin@devling.xyz> <CABsbf=G6JEpM_BWFj6p_xg74QJEb2M+45NZ3OYPJo=MdSo2xTw@mail.gmail.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: valentin@devling.xyz

On Tue, 29 Dec 2026 02:20:29 -0800, Austin Schuh wrote:
> Calling abort before the flush fixes it.

Hi Austin,

Thanks a lot for testing, and great catch! The flush does free the
complete message before abort_pd() can deliver it.

v2 will call abort_pd() first. It also needs a small check so that a
closed association doesn't start another partial delivery, which can
happen with SCTP_FRAGMENT_INTERLEAVE at 1 and SCTP_PARTIAL_DELIVERY_POINT
set. I'll add your Tested-by to patches 1 and 2, and a Suggested-by to
patch 3!

I also saw two things in patch 6 of your v3:

- It flushes first too, so a restart loses the same kind of message (net
  does as well).

- sctp_stream_clear() now runs after the flush. The flush can send a
  window update, and queued DATA then goes out with the old stream
  sequence numbers. On net it gets the new ones.

Valentin
